Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315290;
	b=c8BYaA0Kn2HcPOGa05JEMaCgV/syqh4Nfp9MMf0edkfpO+Xf7S81dsfQmeYaSu3TLaiw
	 n/of9DXhrN7XP2phlgTlPail0qwJU1AnzTzEVGhzD5HD9zmnXZNC19jHJXsWZ1AKrevNG
	 So8+f2+k8SjLDOkR7/feQ3qWbggaHlVmd9qObQaMa8GH/5Xbym96GNVrQLpPY3evs36yv
	 MmNMhnXcTm12ziy6Ws6ycwxH03idjFDSNo0t+Ygi1XHOyQMQodATWn3oYNZx62q+ackw3
	 rD8Ppg0i1x82rHTqg8Ro7EA4H8oBbfv3DnftS/ZKsVQfGbW2XPTC5eJCNPCxSva63ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=jaU/T9e4q3jbQd9QwX81SWLUFY59/ySEZGetV6JiiP0=;
	b=H1la2CcLJut7h9hScSyv5I7vY6KkgmLwE5tGJWSmrx6A3YN+K3im0KQVg2Yoy1rcPhKK
	 OlJSRhyK9iNkNUMxThgn3rXaBmi1U2XDCNNmC5uFMggzLzmQMVl5MSNgVsqfLVkIX9D8T
	 hMYsL/IOW9ydQ4H4oS4mjbCxPxronxfXN2p2y7F8lxYsocGWCEdFei9fZdD4CJwheP9oW
	 n6VKi1xlBf8zVZDdCikafaNTNFNx+Dpzpamg63vZ5dK/9tWNBrgeHgswjPJXcwxz0GlmJ
	 UpkSpmUQEIfG9tjV7MruvUfnB63QknEnk3dS5DF218lOoAQ18SP67uS1KfUxUa20UgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=uapJn3t8;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C87606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=uapJn3t8
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQK1FIL271913;
	Sat, 26 Dec 2026 20:01:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=jaU/T9e4q3jbQd9QwX81SWLUFY59/
	ySEZGetV6JiiP0=; b=uapJn3t8O+eDRfvBPHJl/4+aSIriIG1p8eoQchA1Nqv7G
	6jH9B2VUqFEDjB/e8XTKu+eQYvPEk0UHmt3JvA0g680Ikm/8lFVtL+Niz0nwLGMx
	+QzuULTcNt8qlu4raVoEoQuw/U2xzCXIHxw04HzJQAXTqD5ygVNIyHN4rg92Ix6u
	GbLqkfyBYuOeI+TVVxPe3z/tmTDQQoQYxuXB8Sg0YtkTrZc0WPnhFUzCKwpJFJAo
	swqD47TdLFX4wbYUN+QRVp5DjPSL1+Y0fj6DZjutt1O28nq3lsbc78b+4uHNf8zx
	84jDRqNqlUKqR5XVOZPPUV1VT+NJ56FfQ7KmybJ6w==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f78b3a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Sat, 26 Dec 2026 20:01:23 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGvRGu3937410;
	Sat, 26 Dec 2026 20:01:22 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jtdsgn3sm-1;
	Sat, 26 Dec 2026 20:01:22 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        shuah@kernel.org, jiri@resnulli.us, petrm@nvidia.com,
        netdev@vger.kernel.org, virtualization@lists.linux.dev,
        linux-kselftest@vger.kernel.org
Cc: harshit.m.mogalapalli@oracle.com
Subject: [PATCH net] selftests: virtio_net: require a random MAC after feature filtering
Date: Sat, 26 Dec 2026 12:01:21 -0800
Message-ID: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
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
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0 suspectscore=0 lowpriorityscore=0 mlxscore=0 spamscore=0
 malwarescore=0 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260079
X-Proofpoint-ORIG-GUID: Zs2a0eGiqXZWNgtjuHgxJOpmF_w-Qg_j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OSBTYWx0ZWRfX+CtLkdPm1rPU
 3huztpcD4xRs9Rw08lix28hMnruAOg3B+J9KkB9hFL8hdVdB3uc5yVltIBtcbew1mey54t5m4xW
 EVFlURx2aKzgkh3fnIFn/BSc8wAduFzrrsN1gXHx0E+tNycwoylfLYHsAlByymy44VhhF1xmN98
 GgKkzkR8QZDh1KkClN9NpiKQ/O0RiIMYRajd35xG1hUGpdt+tGoISGT56KA5mIhqn6FFROQn/Ds
 csqoOlM4LSoMRpVejTTwnTrj0TdvIxIML0KCkLlDchQcky17GDoq2AtHeCjB7QNCUoED/RSDn88
 /cZ9nM2v2IcoVJw9IIvi/xqCAELILTBVFUQJRGDo+phZw9X44OqMBraajCQfjI1ADnAtTs0Fp76
 zUVL07A5PshzJ+f1tJm2X37hVr/zm7QVb8oyV8qUsNcjBhUkKLmKRKLDY7EYFmmHOst5hd8E0xc
 NPo0oymW6yC4ZDG/Ddg==
X-Proofpoint-GUID: Zs2a0eGiqXZWNgtjuHgxJOpmF_w-Qg_j
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b301d13 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=sIgrt6OuxsjCvvI-KfwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OSBTYWx0ZWRfX7ObDosGiqa/w
 hySAmSGBWIuibA62MzBvxl2OMPOJcR9wJS1nZUW4YOBVI33lgVRE7O/aCLlIwtVn99cbQDVHehw
 Yc+PQY/W3SI0PPXhQ5iPnTpebjrRt2tM74DcFiF5wZDAuBsX23+a

When VIRTIO_NET_F_MAC is filtered out, virtio_net generates a random
MAC address. f_mac_test() only checks that grep finds no zero in
addr_assign_type, so it passes for both NET_ADDR_SET (3), which
userspace can set by changing the MAC address, and an unreadable
attribute.

Match NET_ADDR_RANDOM (1) as a whole line and use check_err() so an
unexpected assignment type or a read error fails the test.

In a two-interface QEMU guest, both versions pass with the default
setup. After changing one interface's MAC address between setup and
the assignment-type check, the old test still passes, including its
ping check, while the updated test fails the assignment-type check.

Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 .../selftests/drivers/net/virtio_net/basic_features.sh    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
index 31e3dc7096d9..cd48c397e752 100755
--- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
+++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
@@ -72,10 +72,10 @@ f_mac_test()
 	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
 	setup_prepare
 
-	grep -q 0 /sys/class/net/$h1/addr_assign_type
-	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
-	grep -q 0 /sys/class/net/$h2/addr_assign_type
-	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
+	grep -qx 1 /sys/class/net/$h1/addr_assign_type
+	check_err $? "Random address assign type for $h1 is not set when F_MAC feature is filtered"
+	grep -qx 1 /sys/class/net/$h2/addr_assign_type
+	check_err $? "Random address assign type for $h2 is not set when F_MAC feature is filtered"
 
 	ping_do $h1 $H2_IPV4
 	check_err $? "Ping failed"
-- 
2.55.0

