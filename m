Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456754;
	b=VZ+iGdifrR6hEttupyA7KKD94k2IWolYRao7Vv+c7RnnTYu+XypWMAPQ30T1xJz4aeF7
	 GZKHaZestfmYthWrvlAO8XJlDeAnerDPVo3SYk3A9xi2Uw/HtUTiG3b219MVkLx7QHkty
	 4KCPheReISZqIRvYR8l0pGPK/U7I9wZL8zainByttKBMdnLxhYNojj+oKMCwNjbN3yVYB
	 ktxfEn9qFEKeBCmc0M8+gqbCFVwnYQivkzPTDq/DUwO7HBrNO7pq2BZQ8ABRt8Y50tOlr
	 ZkAPCZWUwOsZ5imIcBzJVZQFdm/h14+NspSWE3fFOlGCt0UMoXzOCq7aIfqZYUDmFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hziUgKmYr7ofkKuZpzCwS2U4BiW7e2Owwjno/X+MhDY=;
	b=E5gh4YL7y1CPUF5TtK5U6R73Rot0Q66sZd6I9IM5b4GNZkzpANRkwhLEmFVPpVLbwj7e
	 s4k6NM33TM7Gfwf8ru6VtuUllP5wPj8BjXg89yzLGcRYZMVAPHjalR8aN0eYIDBmdBe/K
	 30sXJlG9s8CpnyeVTanc/q4KswsFqwX1j/UT0f2uo/iC77pnetJD6a7AXCPcRpSJQM7+I
	 wNk/lmLC92lNdZqwXL0BQ7ZeVXAMIpAi5r+UR0l706exTHe8Lv+rnnNz9ElHqhmWQC1AB
	 ju4cJUyTrC66sEVYmtT4FD1CER5PIJsdEPZZdr8C072hF9i46TCYHgV11n2EFIoC32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UADjU2jx;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE52606A337
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE52606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UADjU2jx
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGKUgvL484699;
	Wed, 16 Dec 2026 21:32:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=hziUgKmYr7ofkKuZpzCwS2U4BiW7e2Owwjno/X+Mh
	DY=; b=UADjU2jxdaSji3kny4Tg56WVcrHcdUbhIvtS4+dEF1r8ZSEgdwQNw3LGu
	wzjsE/3bkF/V4djqszHmzLddIMFD239RMuTaGiAt9a9riAbLpUry9DaYWjThAycP
	esEWunC3rqzTumT/t0a9B+U/cK/jOuL5jQvP0RsbCMXm34td3Auuxw8bMYv/DqL5
	fOvnPgJyfLoSZxLw8Yix0fzLtZFtejMOkFCEVtu/zwFEEqtYbNJmpt98wUDagMdZ
	fCkmSUEtfukiNW05uQclAkYBvwW1GjgbTwp7ibZ3wJ7zCf4Biho6C3zoexiyBmzi
	HAssPidZjdP8SnArLuLJcFoV8mxWA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwfx8k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:32:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK8SJx3466565;
	Wed, 16 Dec 2026 21:32:28 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbcm2x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 21:32:28 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGLWQit27394678
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 21:32:26 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3DA9158056;
	Wed, 16 Dec 2026 21:32:26 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 927DA5803F;
	Wed, 16 Dec 2026 21:32:25 +0000 (GMT)
Received: from WIN-DU0DFC9G5VV.ibm.com (unknown [9.61.255.40])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 21:32:25 +0000 (GMT)
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com
Cc: davem@davemloft.net, kvm@vger.kernel.org, virtualization@lists.linux.dev,
        netdev@vger.kernel.org, michael.christie@oracle.com,
        mjrosato@linux.ibm.com, Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH] vhost: properly report invalid HVA in dirty page logging
Date: Wed, 16 Dec 2026 15:32:07 -0600
Message-Id: <20261216213207.455768-1-kshk@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b23036d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=f26akCCmlVjCa7RHGwoA:9
X-Proofpoint-ORIG-GUID: iHzNLfhYgR8ko01oJipPmVYhK0YdyCzn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfXzhkdcPWthkcc
 iUiGra19vM8Te78ZIGqY+MhPK4mzpR8c8KrEy1IUTnrlVfdxGuCOFjjArsGN0HxJMdVXfKQJqAH
 3GamprOUpFjKtYq5Gc+7ierI8osM1lI=
X-Proofpoint-GUID: bUpion5XdjIjDyiAK2RlNv9MnDDuJv8Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX+i7k/QW2IIIH
 FMMqkhXXNjeoDLBXPrdo1faPg0eIbPxVlscxnRh8hDtM5oaK3Goi1ntfcJy1jZhi6HkmIsHlp4A
 le+6qzhzQ7HUptaFgY+doKOGddXV1a+wrEtWgfkxSgk5PwJqiTGoAg7Cv9C8WRZeMrhRa13T43l
 +Jv0vFDoVPOaolHJza4MWtQxeGP11H+unedQfd8iv1zEdENZT02zabC9R6uKqIBCswlW1AXeXRN
 MWR7XMcgB9xM0LMoSurcdy7pAEmcUgLG4JMboKGDG4g1NG4dMaxmT9KrOFdUnheWWpmDb+kJb+p
 vZxiO0s4kJhcjEbuolbEvTwt5wqVjtEJlB0/DQaerj2vamZj/ZCxDNhW8+8aXC+vZKxrE0bhC8a
 M6m5k78FZGzBO8P5SVa5kfWLpCm8QVdVMoky/8dHXPzDSEAu4IQvFCkhtonT4e5ltogyenNNVDF
 tKulCIMGFtLuhIY4HbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160085

The inner loop intends to check if a HVA falls into known memory regions
and return -EFAULT if the check fails. However, once one HVA has checked
out successfully, failed checks on subsequent HVAs fail to return -EFAULT
and instead silently ignore the HVA and proceed to the next one.

Clear the "success" flag at the start of each iteration.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..5f8c5df01218 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2589,9 +2589,10 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 	struct vhost_iotlb_map *u;
 	u64 start, end, l, min;
 	int r;
-	bool hit = false;
 
 	while (len) {
+		bool hit = false;
+
 		min = len;
 		/* More than one GPAs can be mapped into a single HVA. So
 		 * iterate all possible umems here to be safe.
-- 
2.34.1

