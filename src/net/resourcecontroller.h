#ifndef SPARK_RESOURCECONTROLLER_H
#define SPARK_RESOURCECONTROLLER_H

#include <SparkCore/global.h>

#include <RestLink/resourcecontroller.h>
#include <RestLink/request.h>
#include <RestLink/response.h>

#include <QEloquent/model.h>
#include <QEloquent/modelhelpers.h>

#include <Jsoner/object.h>
#include <Jsoner/array.h>

namespace Spark {

template<typename ModelClass>
class SPARK_EXPORT ResourceController : public RestLink::AbstractResourceController
{
    using Model = QEloquent::SimpleModel;
    using Helpers = QEloquent::ModelHelpers<Model>;

public:
    virtual ~ResourceController() = default;

public:
    void index(const RestLink::ServerRequest &request, RestLink::ServerResponse *response) override;
    void show(const RestLink::ServerRequest &request, RestLink::ServerResponse *response) override;
    void update(const RestLink::ServerRequest &request, RestLink::ServerResponse *response) override;
    void store(const RestLink::ServerRequest &request, RestLink::ServerResponse *response) override;
    void destroy(const RestLink::ServerRequest &request, RestLink::ServerResponse *response) override;

protected:
    virtual QEloquent::Query query(const RestLink::ServerRequest &request, Jsoner::Object &response) const;
};

template<typename ModelClass>
inline void ResourceController<ModelClass>::index(const RestLink::ServerRequest &request, RestLink::ServerResponse *response)
{
    Jsoner::Object object;
    QEloquent::Query query = this->query(request, object);

    Model m;

    auto result = Helpers::find(query);
    if (result) {
        Jsoner::Array data;
        for (Model &model : result)
            data.append(model.toJsonObject());
        object.insert("data", data);
    } else {
        //
    }

    response;
}

} // namespace Spark

#endif // SPARK_RESOURCECONTROLLER_H
