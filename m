Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456600;
	b=c9Q8kGvQYcf6IT6mKgIUKJpaSQRXlC8OFkxPRxnwrP8zQ8GpORMxmGXInCIPZrCNsvvb
	 lFydDfCzgxcjKTPbCiSWUWb6zo1hF65mMIaQfWPt8n89ukszehQ+zhJ+ozxR4DRlSF4wN
	 aO9FFJfIpvxsscNphnn25mgrmaQu+e5US+hSjtsNnKgHodOP+b9vheUYc77EuDL/7yCq3
	 TkFt95Kf08+Qmz4/ADTofrfoeTpaFXIMdrx6zAkexEPWKZBQvLdlwPzerpvfFc1U/jtI8
	 adH0D7VsI0vY+CcldQdQmZTNbL04eAfXTou2fZ4ekPjhnk1YT0bucXxhaUhEH+I76bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i5Xw6fJX8Xas2lo4z9td1+bn852C6A+gqhmojZacrjs=;
	b=Ht8gfZUbS1F9CcyaGjAAhvO5U6fvkzUAEek8bvOPi/h40ZMj0Lslau/ZZg/tgkQi5Zfn
	 KZAOiQdxJOwhWROjOpyWlQbqhBaNI/EJHOMiDi++9Ip7fOjo/okG3L/8SFzCU/OemuGdi
	 O0rhRLTzfa44BgBnVaLOjUqUPF925CsPvD1EqanqaaRR/V7zPn/6T0+GLSTTYdN42hjQa
	 ++YDkSrZ3nYjaMXb9mNSqMRz/OQGK0wDM3dPjHHLrG0MvGZ7uLindqZUpq6LpClIAhfRF
	 W1nOCHTqoByrjwkTo45ThCmb2mmoI9mXKfdM9vEzz0Sfic457MHQqr/tgywLUsAXucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tbQDRU0D;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D364606A332
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D364606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tbQDRU0D
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKUH4p486643;
	Wed, 16 Dec 2026 21:29:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=i5Xw6fJX8Xas2lo4z9td1+bn852C6A+gqhmojZacr
	js=; b=tbQDRU0DhNx7/4W9olW1diCm4LKJ/LyuLoLmpWur1NzX8p/E9/MmkfB2Y
	f+ma5fz8ryBZWx6qUSeYXAgaUtsHIEE843rFuWFdGBUI4kHnMHiQxysUQvsK2i+u
	2EENtAyVj++ITCTY4IP8oHfuH1irSihHCbFrhc0Sv6+YZ5zssbUT+bwjAqGgizxF
	sENLdx3iAU9pPQdJzpy30Bja5/g1xhUfUEi6NJdk7el1FX7j7REjV5pAR5rxCLS/
	yRcC/kW/lo0b5bdbSprYHe8ySdhV2ctggsUEv52ma+hYLwlSjwDONd06KBed0B2Y
	WxK3shFHUkm2ZOw9fNWyxPwUA10wQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbq7vh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:29:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8TKF1504651;
	Wed, 16 Dec 2026 21:29:55 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h85d6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:29:55 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGLTsrc18481892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 21:29:54 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 005C358043;
	Wed, 16 Dec 2026 21:29:54 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C801258060;
	Wed, 16 Dec 2026 21:29:53 +0000 (GMT)
Received: from WIN-DU0DFC9G5VV.ibm.com (unknown [9.61.255.40])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 21:29:53 +0000 (GMT)
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com
Cc: davem@davemloft.net, kvm@vger.kernel.org, virtualization@lists.linux.dev,
        netdev@vger.kernel.org, li.wang@windriver.com,
        michael.christie@oracle.com, mjrosato@linux.ibm.com,
        Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH] vhost: fix potential used ring corruption during migration
Date: Wed, 16 Dec 2026 15:28:59 -0600
Message-Id: <20261216212859.455176-1-kshk@linux.ibm.com>
X-Mailer: git-send-email 2.34.1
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: J8TswrixHrVVMhevr-Mup6lKKBNyFpP7
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2302d4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Hs-_Yf_mv4FyDuq5qo8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX3V1/qYP+HzI3
 evwtnXIRgrdLD1D3U4lkqqozc3V6wpHY+Qhx/bGpZ91BTzE6hZjWqoPN8sQB0s6/kG6RTzNI+sC
 l8+djQ09I4KpMMzBlzm10x1JR4pXdeN0xCi1WnZjMFbgYQcfw5gNGYJeDbdKED8hR60WN0Knojp
 o/SBVEDPyKxY9fy/X67g/mivo46h/74maEOY5y5Ihv5DM5KYb762O2QepoBn+V6p+L1Pm6FtqNh
 OodCvvI+IlULd8V2wHA7tI7bzW/kiLyqNP7nulD9nTtwbkNM6RvbDRwV77CF0TB/wLe0HQSYtVj
 FK1vqauUpSewgzO7lGxBwEeay5IulTGLUn1hW4bJh7JflKsHT9ZzeqfijTWwL09r2LcU6lU032K
 wltexS2fJ35U2foBSW8FbQAmixAmOpMl0bO13CkoUeSTDal6Y2GpmIkTxP9HeDGzqFevpoU+kBp
 1zqK4hv755Mn7unL9Iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX/BrGQDlxRZZ/
 XkAEQ7zv7UzeWjursgXHDSg39gADYMQBDtqJHpqm7ZyTIkSbxT9fbSLgxgBeYj85orZFLcLpYcU
 /l3LCKilMt5NzBbR16/KoWbd038Ryto=
X-Proofpoint-GUID: rwahlAmLAY_tshijpQluUUz334yUDN3m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160085

The loop in log_used() always does only 1 iteration because
successful log_write_hva() overwrites the loop limit with 0.

Introduce a dedicated variable to store the loop limit.

Fixes: 816db7663565 ("vhost: correctly check the return value of translate_desc() in log_used()")
Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
---
 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..224c9b8d03df 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, niov, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	niov = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			      len, iov, 64, VHOST_ACCESS_WO);
+	if (niov < 0)
+		return niov;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < niov; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.34.1

