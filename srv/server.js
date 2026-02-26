import cds from "@sap/cds";
import proxy from '@cap-js-community/odata-v2-adapter'


cds.on('bootstrap', app => {
    const v2Adapter = proxy()
    app.use(v2Adapter)
})

export default cds.server