Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661422;
	b=FJ57Cvio2JNte2qjFObum+c2WS8A/o0tUNENerHkeW9A7b7S5osyntdWvtyIU3gFPZ0Y
	 e1/mLEBiI2avMEvXCgw7K4aFFf+Octj2AWrQ9sySuGQHSdWYfxtB4+/pCjsnVxkgiJ9BX
	 6VCJW6HRvUXtEY6yPvM3tXEjFmEUXFqR4RJq39pYGvEOGFkWNmARb7xPcbun3uK2FNDB0
	 VD+8s3junchyrpMWKQxRHRUN0E1dOO9j9dQldlsNn2/CfCK9nspO8DGY1rriArEYknVL5
	 +68bIsj2/sbpmPo8hhduPtoB7H5+kUyGR0QtL8RPRD+sQ3jYnu5FomVXV/Z2LjFhVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=k6APlIZ4GKML3M9GlVToj+wUuiH3TD8AGWCaPG3c2sY=;
	b=cvkRozAm3iYCfCirgAEjFntU7BtgLdNcR7SwXtOdpSsma7LxWkiwRw0njcc8Q3MeYhzo
	 W22hCW1Wog6XUce//LBMXu/HRXbYeePt7bL06wBXxgLsf1iYwK0KnPKb6c/VRX1whMA00
	 owGWx451V9nyLndMYxvuMz7I6430HnoxWIkvL6r7vFQqJKdjKFu8knPuxiJFOOupsq8QQ
	 p91c935nkyTHx7wr/2LQNnjZRxpDgFU6QW7wxVluSX3G4oOkAolknW3JuVTzn+jvUvfKc
	 o3v1w+2ulcnlKRwqK3FZbeIbvSpJhDzuv2NprkqwNsbe9nrJAYL5rYc7Kl9/zF/EkNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dXfbRfZW;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E01606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 20:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dXfbRfZW
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUC51xV3896356;
	Wed, 30 Dec 2026 20:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=k6APlIZ4GKML3M9GlVToj+wUuiH3T
	D8AGWCaPG3c2sY=; b=dXfbRfZWhW2vQUFtcVt3Czo5R8CnrJMAXOA2LMAoUkVav
	iNoD7c9CkRHwt+8MiuN8ENa1aiufl67w4WSqoxUsymaOSHW485ISB+883p71hy1E
	qVCeI0ISpuVKaXddh08lK+8qgCeZGSizuKjewcmlj0SUm+xwp6iCVZpjTAHDietJ
	KSbdytW/f02jfZGkjb6YVvhS3PPT3n8CFvXkttDIaSSTdU5ckuIwyMGDuMhsZmDB
	5T6cgYsSnFXbI38KVR8jEtLsdyKSbTf3/e6tJoi2AnODybUUp11CxkezMg8aHhAy
	RDwBzqqbrAPKXoyGJe8G3G1wMvcPOyzoQsCqDdlwQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt56rm0cd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 30 Dec 2026 20:10:06 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIvH2H1656968;
	Wed, 30 Dec 2026 20:10:06 GMT
Received: from ca-dev112.us.oracle.com (ca-dev112.us.oracle.com [10.129.136.47])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jw4ysuwd1-1;
	Wed, 30 Dec 2026 20:10:05 +0000 (GMT)
From: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
To: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        graalfs@linux.vnet.ibm.com, rusty@rustcorp.com.au,
        netdev@vger.kernel.org, virtualization@lists.linux.dev
Cc: harshit.m.mogalapalli@oracle.com
Subject: [PATCH net] virtio_net: check for control command completion
Date: Wed, 30 Dec 2026 12:10:04 -0800
Message-ID: <20261230201004.2705650-1-harshit.m.mogalapalli@oracle.com>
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
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0 spamscore=0
 suspectscore=0 bulkscore=0 adultscore=0 phishscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300078
X-Proofpoint-ORIG-GUID: 6kheXDMmN-mu1xWrQxkHUcBq9xjcafB1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfXx/nWgOYb4C4d
 6ibhR4/6x8U8vaYzlU9Ptf0/0fl6Wo+nwRJJOmh0vQPNd4LAGfG1HCZPe7lytjuGo8mZW+wtnvt
 BQOLOYNoSZdg+aFgV39F5oFT+SNUYZcH9u0o6G4WhKkL8Wul5RxSVXs34rPfZlyC6R5piWJqpqv
 mq/FPMdls5GRUza4EeUx2Zkte3dEM5VcJzsawT0YTtWhGBnomTKAQ1BIP4AWpBDWsH91rnuPKIi
 LuxptgFExEmCpNENd/IpjMhiBHAi0qPjXna5sL3TEuLYz+lnTZxyX/XncVe+mON21j5kmy5sTPb
 V1ml/rfXkgpNWPl90d9zTpV8woo3mLfRgyxlDlTPijO8y8JeeANpknVfmbqSAF9Ho3EijCdyHJm
 O0VaJJ8/wewzqS7qEFR8AQ8d70xi6HWz69HL2a/tQc2nSddteERN5fjSFKHNYIihI96JQEo73/o
 u+2UwJ/UgMh+DVFEWFw==
X-Authority-Analysis: v=2.4 cv=D7DSufRj c=1 sm=1 tr=0 ts=6b35651f cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=v-ADtSzn1Uiw9GdDaPMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3OCBTYWx0ZWRfX2UZncDh0ynuH
 DvD0KjoXH8WgMygaicRssE6b3cnL7dL6iHvIPo2UqP+i5e6tyFqf1Fwa0WRreimaPL/y9PzSOkx
 kw3tinY1sgl2zfMYZCUEkXGWTpklw6HjuGU/c78MPmGVA8olMiws
X-Proofpoint-GUID: 6kheXDMmN-mu1xWrQxkHUcBq9xjcafB1

If the control virtqueue breaks before virtqueue_get_buf() returns the
command buffer, an OK status can make the driver report success before
the command completes.

Require a returned buffer before accepting VIRTIO_NET_OK.

Sashiko found this while reviewing somehthing else and OpenAI codex is
used for crafting the fix and testing it. The failure has not been
seen on a real device. With mocked virtqueue operations, a broken
queue with no returned buffer and an OK status now returns failure.

Fixes: 047b9b94951d ("virtio_net: verify if queue is broken after virtqueue_get_buf()")
Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
---
 drivers/net/virtio_net.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..294206e5d725 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3612,6 +3612,7 @@ static bool virtnet_send_command_reply(struct virtnet_info *vi, u8 class, u8 cmd
 {
 	struct scatterlist *sgs[5], hdr, stat;
 	u32 out_num = 0, tmp, in_num = 0;
+	void *token = NULL;
 	bool ok;
 	int ret;
 
@@ -3651,14 +3652,14 @@ static bool virtnet_send_command_reply(struct virtnet_info *vi, u8 class, u8 cmd
 	/* Spin for a response, the kick causes an ioport write, trapping
 	 * into the hypervisor, so the request should be handled immediately.
 	 */
-	while (!virtqueue_get_buf(vi->cvq, &tmp) &&
+	while (!(token = virtqueue_get_buf(vi->cvq, &tmp)) &&
 	       !virtqueue_is_broken(vi->cvq)) {
 		cond_resched();
 		cpu_relax();
 	}
 
 unlock:
-	ok = vi->ctrl->status == VIRTIO_NET_OK;
+	ok = token && vi->ctrl->status == VIRTIO_NET_OK;
 	mutex_unlock(&vi->cvq_lock);
 	return ok;
 }
-- 
2.55.0

