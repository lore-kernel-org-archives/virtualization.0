Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088188;
	b=qZaEyfRf2Xyn34qbXxyJz9keVZqIstaujkMOW27rVS4w7z5eW/eAQPBrJGTZruWeRMOb
	 trKDui7HBlYYVzfqxNUkOm9BQqhC8IDiBfbxbr4wfKmYcH+BpIf0wVlyxjyq5SumfVvXO
	 FKehRr6cKDSj9QoFVS2vMhfPQmGZgKmdej2H9ogp69xjFYzTfgnUgxvT1mLHNEO9kvFRi
	 Z27NW9XJlz1VGBQB7FkH8XDw2PLK9O/IM77/OPXawKztvbWJz5FMEizVMMwYw4fkTfIBv
	 eNyThPjJ4NEK035Vn8fm7go2kAzC3MISgpPk0EbYVS3pfnh+U7lsRJi7/6rjDwPO0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=iuH5LZPZkGefr2cwUlkcNgsMOHWDaxh4NxS4LYTEjYg=;
	b=wyWTZGn+Pq6Qlih8fvbZnIkKO7RnM2hlrmE90uelWWxwSPj2pufgbs2XmhLn771Cvh3V
	 nBoeTuBexhIjUBUhjAMxxZlLqBNnhEsDAj1V0aK5FtCCoDTufJDvUTkWlOx4qSUOg+GKw
	 2VqFXVYrhYoSvRnRS3uYkmpqoGH7tGl3lPPTjFpKReRbC2tuUuYNBIopWQUTGBlKinGIa
	 qMkJNK1TfS3jho04ETau7/FT1BUKy4C7T++P6KXmOn7z00quFqy1dGTg+1hCWiNcWNQpG
	 3epvyZdTIK/IUYYzv3/vYRiL1WlVSZOsR+j0x7hZDAujFDFUn6myW+05Too0tdPU5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bKozmxQR;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE64606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 01:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bKozmxQR
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKVWBe424732;
	Mon, 30 Nov 2026 17:23:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=iuH5LZPZk
	Gefr2cwUlkcNgsMOHWDaxh4NxS4LYTEjYg=; b=bKozmxQR5BLZxwQ1Vre/2lbNK
	uZ4U5K8HAusIKLV3sl0JQSvisC766JEj9cgtwDajoR/ZOxvG2podLAkVtBu9n40a
	1NKmsFCAd0PU792CnMdwpgCqYo0i4tzYxTMU97D4SYpsunaw1/Cva8bCXQVkZ3me
	Hp2JubsZ546wCutOehl0OkhyrVr3GgAtA3rAEXjbbR11eI0dL2cwBKdngOg+1YQr
	to/CseUfOb/3/c22QIl1mORWu/lzMwqAaZOZuLkSE08R828i7ia5y+e5bPlcs3BE
	peWMNMC4EoAGNQqsfw/DQ6h9iVmC3ccAzV5ZrR7GEiocMQ+32aDT4zc9LbQCQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j8gfp3hhm-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 30 Nov 2026 17:23:02 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 1 Dec
 2026 01:23:01 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Date: Mon, 30 Nov 2026 17:22:30 -0800
Subject: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
X-B4-Tracking: v=1; b=H4sIAFYhDmsC/x3MQQqDMBAF0KsMf23AiSKYq5Qugv62s+goSSiCe
 PeC7wDvRGUxViQ5UfizapsjiXaC5ZP9zWArkiD2cVId+vDN5i2bs9QwM6quHEdOMzrBXviy494
 ecLbgPBqe1/UH+RsIcWcAAAA=
X-Change-ID: 20261130-maintainers-9e211de44e69
To: Stefano Garzarella <sgarzare@redhat.com>,
        Stefan Hajnoczi
	<stefanha@redhat.com>
CC: "Michael S. Tsirkin" <mst@redhat.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
        "David
 S. Miller" <davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Bobby Eshleman <bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: DPXf1KEgGLWfGfe-1o45BLCrGZuMIvYH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX0e5RFaBVecu+
 Rvf3rrEkvtAg7hG3FdAc1OymvYiWs67bG4Gkcg1ZVc1Vno+PPINKlQ3oLR12QzGTXQfk2KHlIi2
 G0btq0v7mgvG7Srd6ZmjfPiUJyuXYw4fvjJRmbhf2oL4N3wzReePciaOyYnglBareXHVQVCkPSK
 olETuCyRe8aVwaF8HGpXHazxH7G9q/RwiNT12fQdejN87t5lQnlq2dC61fApDWbeep61euphMcN
 kd3u+JnvNAWQF2BpITVq24m/L04O/QpScqCV4wMWElhPEmt/SVkwxMGW/yt7DtCkMaKa81ruzsV
 cMEMOsMzmTJK4ZlTXu8FQz8JTkcIcdtN/A++Gj1XFpg8I//B2kyJT/NYCQsp//QZmlT5N2n8UAo
 pBn4bC2vrj28ZXFUfr2CTnQO7Olevio6kAAuejcifhOyc0vo+wMjpi3JZpj6KZLN49DJFMQnSR3
 Il5gzpmRuTuhPVxmvsQ==
X-Authority-Analysis: v=2.4 cv=MsPHeGae c=1 sm=1 tr=0 ts=6b0e2176 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=VabnemYjAAAA:8
 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=69LWc1rl86c1DZQ69rIA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: DPXf1KEgGLWfGfe-1o45BLCrGZuMIvYH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX1tay33kJtmoq
 o/Obn3UiLfBeWsl1m9L/Oes+H/LE5ze/Jd/Q5mAoHIB0aAZRuioyzx3RlfVhHCaVyLb3QBCugeT
 5FVoBKP/tyJMQOl20LqCOv1INh/CUS4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01

Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
VHOST VSOCK DRIVER to further help with patch review and ongoing
maintenance.

For context, discussed offlist with Stefano and Stefan beforehand.

Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 MAINTAINERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..5d7e26b383e2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29628,7 +29628,7 @@ F:	virt/lib/
 VIRTIO AND VHOST VSOCK DRIVER
 M:	Stefan Hajnoczi <stefanha@redhat.com>
 M:	Stefano Garzarella <sgarzare@redhat.com>
-R:	Bobby Eshleman <bobbyeshleman@meta.com>
+M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	kvm@vger.kernel.org
 L:	virtualization@lists.linux.dev
 L:	netdev@vger.kernel.org
@@ -29945,7 +29945,7 @@ F:	drivers/media/test-drivers/vivid/*
 
 VM SOCKETS (AF_VSOCK)
 M:	Stefano Garzarella <sgarzare@redhat.com>
-R:	Bobby Eshleman <bobbyeshleman@meta.com>
+M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	virtualization@lists.linux.dev
 L:	netdev@vger.kernel.org
 S:	Maintained

---
base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
change-id: 20261130-maintainers-9e211de44e69

Best regards,
-- 
Bobby Eshleman <bobbyeshleman@meta.com>

