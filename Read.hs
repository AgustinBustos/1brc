{-# LANGUAGE OverloadedStrings #-}

--import qualified Data.Time as T
--import qualified Data.Text.IO as TS
import qualified Data.ByteString as B
data KeepTrack = KeepTrack sum min max

--nlCounter prev next = if next == '\n' then prev + 1 else prev 
nlCounter prev next = if next == 10 then prev + 1 else prev 
main = do
	start<-T.getCurrentTime
	--file <- readFile "./measurements.txt" --13 secs
	--file <- TS.readFile "./measurements.txt" --50 secs
	file <- B.readFile "./measurements.txt" --6 secs
	let semiFile = B.take 1000 file
	let result = B.foldl' nlCounter 0 semiFile
	print semiFile
	print $ B.head semiFile
	print result
	finish<-T.getCurrentTime
	let finalTime = T.diffUTCTime finish start 
	print finalTime
	
