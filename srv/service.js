const mysrv = function(srv){
 srv.on('cdsFunctionName', (req,res) => {
    return "Welcome " + req.data.msg
 })    
}

module.exports = mysrv