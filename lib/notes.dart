
//? location => latitude and longitude
//? location has location providers => gps and network
//! gps: 
//!pros : 1.get the most correct location (fall in 2 meters only)
//!cons : 1.battery hungry

//! network: => phone number or bluetooth or wifi
//!pros: 1.not battery hungry 2. quickly 
//!cons: 1.(fall in 2 kilo meters or more) 
//todo : to solve the location in network use an accuracy when get the lat and long for location a few times and then take a biggest accuracy that mean a best location of you(like ubber and whatsup when send your location).

//? there are two types to show location to user:
//? 1.  get lat and long and then using them to show in map .
//? 2.  get lat and long and then using geocoding to show to user like a text .

//! permissions has two types => normal and dangerous .