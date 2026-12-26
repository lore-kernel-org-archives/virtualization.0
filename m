Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314297;
	b=MwkYda6nXm+wB/+V1oML7deT+Ne0YzG0RJTlMTTNMABz9PKuxvHDR2hLAp/RApYfcCVD
	 7JsD6bZESy6fodvnegehxaNa8M+Dz4igzeBQEdldmURg/Bd9z8kDCabIncnigJHFS6kb3
	 6h9qbPgApUU9UBg+hCON8AT25h0K+/szCrsjVG+AIqtQqe8ZRX20CD7GcTyJBmsqoWDZc
	 S4k6n1BGicD84HiSambHIvqGLnpKNe+WvVIfp4THqRoNzN2Pi4b/kMKd/kbFunYGce6ej
	 x0MrZTPcwu4DdEW/tNTw73abbAZ/YT4IKBbi/0MBfbAKxekqVAW7pq5L6jaYANp/yTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=yKfcUi7MDkr6FYOTxJX9Inu0GpQpA7OViujjYxCw3zE=;
	b=GgKGbHyxbbprhkryO0SPLa2ngJXDEUHaBi6hEojN6hOs0Gf3DJ/wbWHASrhsOBaVti9e
	 A0C1HEH4gsG8Y/5yf1fhbMiRtSfVvVq81FqCxw8pnRiW5nM9t99q3R612URNZQnc3dPQW
	 DVlcYS8R0SGSmxOxNwuaX/9RvPn8NfDTuIUWKCAumK7OSDnZtHSXKaP0H9aeTf7SvNQ1e
	 zAFkI6nK09tQZLqg/sY8EMiNOGR17NqFldM/jHecUb7vtbLIja9X6SFLw3w9TqQhcR05P
	 VNqH+nYQGgoAlmyPsDZCfCQ8Uc7a1Kn0uO1Rq7VMnmINbnbq+5PdK9886z3YNMRaCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=01ydY+mg;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603E6606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 19:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=01ydY+mg
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQJKmIE999581;
	Sat, 26 Dec 2026 19:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=yKfcUi7MDkr6FYOTxJX9Inu0GpQpA
	7OViujjYxCw3zE=; b=01ydY+mgfJQw7sBd9E17kcDCyjYsOCUS+qi73vvk/QgMQ
	BsvH4Oys/nXCq8f+Qsdxv0qWX9OuaYI8sIK8yJ2Ujokc6ltWzgekao4Ylw2M4+ft
	lG/vRh+p2Jo/v4EAYS3IuUvWM0DJoVFTMCPM+3pPp6AvMziwTDyoXUXjRTwZ1tcC
	Ub8ZQMQBQ+16zMYvkOoE6nkXRWWmLl+WTBKNcWNxzDHwze38T1GWCKqT7APPzHo1
	G4KFAPWZSQuK/Nwkd5/2AY9GGggqbHCIJTZb07xJqQHgH013+S5QVhCkX9SrIvuC
	/9jo4mvR9pHoDtYV4vQPvkAFbfiI/TfMm2+VcI8ew==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4g98byy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Sat, 26 Dec 2026 19:44:45 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGvXwo2753065;
	Sat, 26 Dec 2026 19:44:44 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jtcj7nvus-1;
	Sat, 26 Dec 2026 19:44:43 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        shuah@kernel.org, petrm@nvidia.com, jiri@resnulli.us,
        netdev@vger.kernel.org, virtualization@lists.linux.dev,
        linux-kselftest@vger.kernel.org
Cc: harshit.m.mogalapalli@oracle.com
Subject: [PATCH net] selftests: virtio_net: check the second MAC feature prerequisite
Date: Sat, 26 Dec 2026 11:44:41 -0800
Message-ID: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 phishscore=0 spamscore=0 mlxlogscore=999 suspectscore=0
 lowpriorityscore=0 mlxscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX9fGEDOIVl2+d
 S027nkIzOrsoP1rq0eoT4Q4v422RKRsmX+feYg208sn7UXFoPF0pZrpVdmMbYw/6YZMszIDwJLH
 sp1ynTf2+S0zR8DSXo+frMO37eUjy16BtZ1pDJbG6MD8fbHc15OP
X-Proofpoint-GUID: qYOHzZCNTMhMLw254cZHpnpmgpbwd8hF
X-Proofpoint-ORIG-GUID: qYOHzZCNTMhMLw254cZHpnpmgpbwd8hF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX+MPcOmW1lKRX
 Emc4AAhAs/MP/0Nor477z4Fh7emmKyYg1L+oucb+69jH6XkOHfaj9IXvHuHpsHrgXZAdSTYTf9f
 dg3guxlmEYvJehAoTcs+nHcYqMBtzxgVqsnJm77ZI/e1vxMDoDaiDCtZxQzjDRIHCxW2CrwPHaK
 da7uVmVLYFkrhfcAz0u61I/rcRWE5OaZuu4gtRbw6tYrR1DEedtozpe49Ck5ZZAtp/vq1SQNz+E
 l7thm1sNZILuesrsk9c5bQtSyT8REGDY7vXna4nMcrHwpjnbv7gwl2lMEKaD2WALxyj1bXGjLUE
 6RZUL3ym1a53JpMCeAGbQbWopadU13/4gIenWrxYDhX8OyOmgay4q8eG5d2mBBQ6U5rFVnywd7L
 ujrYBCD1i2zQBzU7P/IV9ED2j8loITSDReQ257Oib4IeM82RzbqfY3olQeLH46dby2ClWteKgRO
 ZhOy7GqecHJu+M8fiqLGdshz0qeR7y6J/zYPK564=
X-Authority-Analysis: v=2.4 cv=Dd2COftW c=1 sm=1 tr=0 ts=6b30192d b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=waJTrTZ-dXRRjbT1_18A:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13473

f_mac_test() checks h1 twice before filtering VIRTIO_NET_F_MAC on
both interfaces. If h1 supports the feature but h2 does not, the test
continues instead of reporting the missing prerequisite.

Check h2 in the second prerequisite check, matching the diagnostic.

Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 .../testing/selftests/drivers/net/virtio_net/basic_features.sh  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
index cf8cf816ed48..31e3dc7096d9 100755
--- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
+++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
@@ -53,7 +53,7 @@ f_mac_test()
 		log_test_skip "$test_name" "Device $h1 is missing feature $VIRTIO_NET_F_MAC."
 		return 0
 	fi
-	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
+	virtio_feature_present $h2 $VIRTIO_NET_F_MAC
 	if [ $? -ne 0 ]; then
 		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
 		return 0
-- 
2.55.0

