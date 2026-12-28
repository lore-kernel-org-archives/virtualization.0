Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436320;
	b=hlwhr0CbvjTyezYNrVFf/+qspN7t+ooy4+nSf+ahLVvRbK663CgzLHkn1OJq+50Zv8kz
	 toPOtFpdN1V6qF8ia9+DbIwrNoETyyJ+s6AiMtMkHY8vjYk8mX4qE3NwBWfcgegrV9Gig
	 /xXn1qQPlk/UQhKuaLJwtwQWLrGfDBRiZcI0s3kxtppQhqH18OyxcF8aU/38261JwoEfx
	 52mCc8H2RbpYgHEx5yy8w42twJ/rgyhdBxxtmoEi3E7iMnAkQ48mTn4O83Zi5b2vR1jci
	 D6ExEIdsJGxcydqfZ2gxmNPRGLCBkWdnOell3XvuuEBy5sZ5NbP45MduO7hWq7xhJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis;
	bh=y3259ie3Mnrg8EtBWHjZaByReJw1MTmWuaunaZiEolw=;
	b=wBorcd0Lh1K/fURvzmxSsuUotPWp0vfk1stxNuTxSoDt8NjthwzoCFAioHqzVGjYq8Iw
	 lNTPX1LFvhNmWpVea0dOhaLafUj1usAs9wdvpLwXhccph4QxLRGxvQv3awEba9XWF9BYb
	 dmdE18XdC3Zh9m753iWiJD4oPARL167zys3/jfz4s8kPxim5ctwaa9eTpZy+9HWqeJOBu
	 AhIPR6AfKa2tCTlLR0zzwTG4SJQ2DIEFd0KYdyZNwH/USzRb7knSUZBR8CxSh8cJOES+n
	 ItYL7E37OPoNEED8KxjuZXHxbATUwUZ6AV/9ioAkT+i20HbsD6WUtFhDrMxWkGInswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=GYUQ4pmi;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42167606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42167606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=GYUQ4pmi
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS1dLqv1826618;
	Mon, 28 Dec 2026 05:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=y3259ie3Mnrg8EtBWHjZaByReJw1M
	TmWuaunaZiEolw=; b=GYUQ4pmimE4Wap16YYOMBaDogty1SpXNuQbJJucgoPiww
	WfmZ8p5Jza/cNoNFu3AAf6GYMoTNSVcZYhN+s6PRCkqfWrAU/5RIHDr3+CVaB2gp
	nLndlmR2uFz84orO+KM8ru2b8r60YoAXzmVGdguVXiuPe9WmKzU2Iew11roJzDCi
	aZpp5pYdbAkXNG3OymSQwYkVzeZsYmtx5ezPBPS8xPViLL/nxZKLGu+1lXOpLlx3
	O8FTQU+1ZceYGOCQ3ebH6N0vgVv50MCQ0FWca1WIDvC4a+vAhizAen/H5sdLsPAJ
	HQ7JTnftPyedfsINZXVGyVN4BdAIKjudkxW2a670g==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5mbh6uh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 05:38:30 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS58rLU2659764;
	Mon, 28 Dec 2026 05:38:29 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4juhc2gfcu-1;
	Mon, 28 Dec 2026 05:38:29 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        shuah@kernel.org, jiri@resnulli.us, petrm@nvidia.com,
        netdev@vger.kernel.org, virtualization@lists.linux.dev,
        linux-kselftest@vger.kernel.org
Cc: harshit.m.mogalapalli@oracle.com
Subject: [PATCH v2 net] selftests: virtio_net: fail on MAC assignment type read errors
Date: Sun, 27 Dec 2026 21:38:28 -0800
Message-ID: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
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
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 mlxlogscore=999 phishscore=0
 spamscore=0 malwarescore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX9HDZKPiaorJI
 okjsbWcD2QbTfstHVH5Zlm7aAcIswv07LthWmcVgxkBOGxdjYR4Yariv2ON+I1rCZtKmAf94JmS
 KFAnC3Gx5I0266hilEHRLay3pcfuHkT/xfPc7WV0YEtnZ8r/quDDOmGt6sg/EwM32l5sEXIZbNA
 POtnCHzbY5RhcaKfj2kMije9Kdgy0EsL8A1Zx/KVTbSoeGjRDe5MA/giAFUHUxT5jiTh/AdW+fK
 o56hCk2153gmcHQchNN0if5ptlr7bc3ACgP/88+8xFhUlZ7Zt5a/h2/xhEbnL6vd8QkxZFpILlE
 Tj4u3vbDezhMz9wYp8Zrt2nAIdhn8IgIs7d40hXCM+HGLrfeLojTYu+QBpBrknDnpib7iHI0ol8
 b1L85T/OV8D6Uv4SNHRpMaiuR8rzcXkyQcXwDCB9RzpUmc0BVfMvBmSvicLtPQA/TMEilS2Bs2c
 uNmnVAg3Uo7y9naZOAg==
X-Proofpoint-GUID: iFsYNUwtdoYs-lmqG_eHpluDoYOoEo4n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX8ZSVCFNAK7tY
 GZVUi/rE+HSZLG2m4qdiI5GqNJxHrgjGZMmCXoNA00D7ZipgfOIt9N9+BfeSffn6a93olBlfFll
 zyKp081b+kGdbxQkS0DT0BBK6aeshos1dc1hSv4Dep1F+45DgGfV
X-Proofpoint-ORIG-GUID: iFsYNUwtdoYs-lmqG_eHpluDoYOoEo4n
X-Authority-Analysis: v=2.4 cv=W4itxhWk c=1 sm=1 tr=0 ts=6b31f5d6 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=c92rfblmAAAA:8 a=yPCof4ZbAAAA:8
 a=g6EY7Q6AccDlgkn_eXkA:9 a=GvGzcOZaWPEFPQC_NcjD:22

When VIRTIO_NET_F_MAC is filtered out, virtio_net generates a random
MAC address. The filtered check in f_mac_test() treats any nonzero
exit status from grep as success, so a failure to read
addr_assign_type passes the check.

Require a whole-line match for NET_ADDR_RANDOM (1) or NET_ADDR_SET
(3) and use check_err() to fail on a mismatch or read error.
Userspace can replace the random MAC between rebind and the check,
as systemd-udevd can do with MACAddressPolicy=persistent.

In a two-interface QEMU guest, the test passes with the driver's
random MAC and after a userspace MAC change. Temporarily removing
the expected sysfs path fails the assignment check.

Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
Changes from v1 to v2:
- Accept NET_ADDR_SET (3) alongside NET_ADDR_RANDOM (1). Sashiko
  pointed out that systemd-udevd can replace the random MAC before
  the test reads addr_assign_type when MACAddressPolicy=persistent.

Sashiko review:
https://sashiko.dev/#/patchset/20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com?part=1
---
 .../selftests/drivers/net/virtio_net/basic_features.sh   | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
index 31e3dc7096d9..264f6e1770d1 100755
--- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
+++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
@@ -72,10 +72,11 @@ f_mac_test()
 	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
 	setup_prepare
 
-	grep -q 0 /sys/class/net/$h1/addr_assign_type
-	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
-	grep -q 0 /sys/class/net/$h2/addr_assign_type
-	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
+	# Userspace may replace the random MAC after the device is rebound.
+	grep -Eqx '1|3' /sys/class/net/$h1/addr_assign_type
+	check_err $? "Expected a random or userspace-set MAC address on $h1 after filtering F_MAC"
+	grep -Eqx '1|3' /sys/class/net/$h2/addr_assign_type
+	check_err $? "Expected a random or userspace-set MAC address on $h2 after filtering F_MAC"
 
 	ping_do $h1 $H2_IPV4
 	check_err $? "Ping failed"
-- 
2.55.0

