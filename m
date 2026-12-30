Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611404;
	b=el3Z/VDD2L3PHQTw72XZWh/cky9/UoJiDRM2NBS8x9ovGCPkg6k2yhfnqY2EIISS628W
	 IePyy3EpCpwHcOw2vXk96cMOzCvveP3gzf6yrsXnmeBQy082iLVgc6Z9WXN+41rt5xKK6
	 habSANkU+qaphrXUjVy7e1mmqaiKKcKKNeTyBsfAb5xfxxnSb1rIfR2gql5/muIcel/gz
	 DpBNah53JSh33zHFynL1RPagd0kF3QLu99AlHJt8SmJ1fpV/TboKuVbqTwg54fLrSHFC6
	 GLGqkRDJmJcGdRnsTAhZSaJ5Bq9eXzuVkixhvlWtv312P7FFe9QQRVA8KDCatdzCXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
	b=FL9/QeCwsD4cHsBY1zaPvIQxD71tBYeNDiWud1VFqKf6Q2hJJvt27XBY97kmPDH0ko5a
	 AmagVMS2rW06lFm5zBIWeG1C/LRRmR0Xv2K7ueZKYlFHrFWZ1k41I19IUR2Tt7F+U+UgV
	 y5ttHXHoU2c4xc+Lk5DQDZbnLb9JcNSWcCyHg/pqJjgWvcPh/arq2XtWDaR19nCPsovl3
	 3lJf7UBr+EGevLA0PdLiRXPjWyVHJnqFdIeC3Og5695/1mrogschbi3+g1LYI7X1caVsW
	 +K5cSIbVJgUI199EqEm0y3pkygGSQPOtUqL8YgQmp215HuWx5+dtXrOZIFFhM7D2lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XHqtngD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HM/jjBCP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EC4606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHqtngD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HM/jjBCP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbKxn2516035
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=; b=XHqtngD/rmmbstSp
	hJvWUg4XXs9ZFs7LbSiJ/TuWHDqKSHNm63Nn3fthRjagIfE+uWtjcuAEW8a1mM3S
	ndvLSHHHv6zYLaSj4XiXHIXM0e+uX6jUNuKfksfZZUuAQtywIVQHYuZTlm265SI2
	3asGhIcizJGW1SaBveUTRnK/yN42RDAJfyUUoi1SVXPRGHZlSefc6gYahWIYS8O5
	GIXn513MnaZxM0MSG3PZyYixdfoefDe4Whb0SG47hb/CkfK4cw0GYZU5AVSgxjAs
	NaBIU5dW9zgK4C5Eh1oWc3qERPmqEYwVuLhTjbchpfpAuz0/7Oa3ZPPwKGt4XaPj
	wzE4OA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31kw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so5022119a91.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611402; x=1799216202; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
        b=HM/jjBCPwQfeCGS+7izuumXqpRa0uC/9P/5sBoa84N3Xvm22/Pw/866Kvcv0yIHLmA
         pjpkhVMuAHBGJ2s5EvVy1TnLjawEnusqgvKkeFsvEOgMjovVIeyP6IjdN9tTxQT6Kfjz
         JxojDWDjfPICRyZQ9TWA/72+7DwVmrZ/BzGiY+yFArY6sdIKCnsBNXM4z4Z8oKxQ97bT
         jCURBxrmpBid5PIjBc+jHiT1WVl3t7cz+aOyFWghR897pF7VY51qm/5k7T+IKF8wemZA
         wWCReAKC9Wt47SCaHSI5ktmyViWiBkkFuTZbMgXEqnwAQkCTuRV6tXYlFl7xJwCWW5CD
         y3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611402; x=1799216202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
        b=hs/gPkOL4KmsnmWvE+yAd693TKCRbvABUCiO1gYaIqRwMrLrFy5rWNgp0CXy0U6Mle
         r625vk+Vi9QknK5OAlh7oHdiBs0bJTINSikKHdgpygULGkfDEYiwz/GulwqOMi0U3UCo
         jmVn0YHp+7TK7ks4nXmBKtWWuJOa9Z9M7r4iyTR41qONZAGq0U7ROnTIaaxmMEKc8nCr
         htFKj2Rpj3gpxtyr9kFp7qvc3XDO9JueTXXgelKLNqQl158O7DIesKcqucyfeayXVvBr
         pYUKsrfBKaaRIyac8iqp7fm4eXfm/iON/X956dcTEh4eudpO3Efr3TUo6l/EJhBr/LPn
         iWPg==
X-Forwarded-Encrypted: i=1; AL+hErEtiIeLxHzBF5ALNQX7p4Ze1jIclToSFeU5DPUSqNucXn7osFAmGtoqAItGi2mxgsKM2HAcpgkigo23L2NT8w==@lists.linux.dev
X-Gm-Message-State: AB4q+uElYzwdaRQ2pj5JO5EGG7ILLD5alJ+4qwvFmPKdVkLR8TSzF6Wr
	XFMJ/3ZvN5yJRDT2e4eNZiYTw8UOSrKQowTq9YmJoFc+NFwZyYBQ62e7C8dIYt2eCiZQh40Xzlx
	JV0to2l1VutQnARrOIvT+oFMO31rZ+TbSJFL6AwotZ4BSmC7tLgdI265KxVe3bWUV8XDICg==
X-Gm-Gg: AZFdTZcrPWD9UTeavYn8q3lVQijiANwPs4VLOMG2pXud848CBApvslCMgH5NavicqTr
	YCMNCqXYSaK7u2WsbtuWOzLCjMDPzqGs3slJJCXnccjgk6k8kVBbR0MlB1eY9JHtMCvA42MZJSh
	7fOW9I29gHPvXMidiwaE/2oA5TlAtaOI0E6+GpqvkdCT81m0s1HMVY8UJL4k7LyWi4u4a+bF6pR
	Bm5BCs3oAonQ4Y3m35na00/khpMcpz3IISaFslvCc7vdWXM49BZ+/uz3CSdfL+HfZ+4tbcA2t4V
	kRBK1z2DjGAtmAmKn1wGh0ReOibf10JdkNq3eRJBM3nMZ4jPzglIkQYzTyyiuCbl0V6QR++GdLV
	Pv4JOxcmCVfF+hOb1JmjJQkIfqSVrQ835dSoyT8EQHpxgX5/MKnW6GmmrDEMM8hL+3aZ12/UHJ9
	ArN7kYmihceTSY6+oFydg=
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr13136029a91.54.1798611401652;
        Tue, 29 Dec 2026 22:16:41 -0800 (PST)
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr13136001a91.54.1798611401143;
        Tue, 29 Dec 2026 22:16:41 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:40 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:55 +0530
Subject: [PATCH v5 21/25] drm/msm/dcp: Add DCP IPCC power notification
 driver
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-21-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=10283;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=x3A9NN9s8xZdWFSmO8QOPwon0nBbi7HdZ6pGGRaUYaY=;
 b=BemXDJtHaiznmvLVMk9/zwO6xSqjqVGxJL1xi4HEDOo8CY22PIP8UMtReh0sBuZ65yVnGwbnB
 tI/IJb3DKvLAjjcj8TNKKApUIcsZrZttkglHnsT8Nz+ilnshQXFUUTT
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3CQkG5VzQ/VI
 QpFEnlPItB9m6y9Nh9NlPYlRTKeOzGwO61BUtyMb01pdPGFuKU8uk2laQM0n1IhvVGRuT3kdJL8
 q0/C71yJa4x5CS1LhxfxZsfw39WvNINROiEdl9RG4LkgKxO2/qcUJeFxuMzawuOUstD2vIWpEmT
 y/2ottS5YzUOm8wNUdgHFZfyEh6H0kdJuE8W+wkpKC53a12ibTfz30GIQjhmyf/VdDcuff9WH4C
 EKMc/YdI47XD7oj9WO/33DH9TwsVpR6O6FUcUiQM/bzEzUD2YICp1ZI+ukEcvMSwgA7p9Dq+CC/
 HLzpP1Z7Oty+fkhiVDfsAb+3Ku1FexEg8Lno8WvRicN+mzXySONjsDj3xD5xjHLkdiAXznsrgmH
 LRnHse7W5RJOOAON912usbXp8BQiVrTo1PNRu6CKvzRFvc7cEmyxC2OmsxVapA6a8zeztrXleRt
 unJL8KRn+gfERF5pvQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX77+MJzme0wEQ
 9mSt1rOHyP/BmOWPRwnUwOpxEAUfc6J1i6xmqm0ywHbtFIhXs1JfCO0+hLLK5r7s4p1qCGpIfW2
 oKKksDqpi3SMWR9N/hKRIWvL11KtCLI=
X-Proofpoint-ORIG-GUID: JzJ8M3Mx5qZi5XmYupD3wtMcoTkpSnzx
X-Proofpoint-GUID: JzJ8M3Mx5qZi5XmYupD3wtMcoTkpSnzx
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a1ca cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Y4mq0qd6agYeguAwTmwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Add a platform driver for sending DCP power notifications over IPCC.
Wake DCP before registering the VirtIO-MMIO child and coordinate
notifications across system suspend and resume.

Build the driver under DRM_MSM_DCP with mailbox support. The VirtIO
function driver follows in a subsequent patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig         |   2 +-
 drivers/gpu/drm/msm/Makefile        |   1 +
 drivers/gpu/drm/msm/dcp/dcp_power.c | 300 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h |  16 ++
 4 files changed, 318 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index 4d678a8074fc..8a320d0a30e2 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -117,7 +117,7 @@ config DRM_MSM_DPU
 config DRM_MSM_DCP
 	bool "Enable DCP firmware-delegated display support in MSM DRM driver"
 	depends on DRM_MSM
-	depends on VIRTIO_MMIO=y && QCOM_IPCC=y
+	depends on VIRTIO_MMIO=y && QCOM_IPCC=y && MAILBOX
 	select DRM_MSM_KMS
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_MIPI_DSI
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index ddda5f665462..b6b6368ea227 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -85,6 +85,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dcp/dcp_power.c
new file mode 100644
index 000000000000..bd012b88c483
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.c
@@ -0,0 +1,300 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Qualcomm DCP power and IPCC notification support.
+ */
+
+#include <linux/completion.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/jiffies.h>
+#include <linux/mailbox_client.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/virtio.h>
+#include <linux/virtio_ring.h>
+
+#include "dcp_power.h"
+
+#define DCP_POWER_NOTIFY_TIMEOUT_MS	10000
+
+struct dcp_power {
+	struct device *dev;
+	struct platform_device *virtio_pdev;
+	struct mbox_client client;
+	struct mbox_chan *power_chan;
+	struct completion power_notify_done;
+	/* Serializes power notifications and their completion waits. */
+	struct mutex power_notify_lock;
+	/* Protects shutdown and response-queue state shared with IRQ callbacks. */
+	spinlock_t irq_lock;
+	struct virtqueue *resp_vq;
+	int power_notify_irq;
+	bool irq_wake_enabled;
+	bool shutting_down;
+};
+
+static void dcp_power_mbox_release(void *data)
+{
+	mbox_free_channel(data);
+}
+
+static void dcp_power_handle_rx(struct dcp_power *power)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (!power->shutting_down) {
+		complete(&power->power_notify_done);
+		if (power->resp_vq)
+			vring_interrupt(0, power->resp_vq);
+	}
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+}
+
+static irqreturn_t dcp_power_irq(int irq, void *data)
+{
+	struct dcp_power *power = data;
+
+	dcp_power_handle_rx(power);
+
+	return IRQ_HANDLED;
+}
+
+static int dcp_power_send_notify(struct dcp_power *power)
+{
+	unsigned long timeout;
+	int ret;
+
+	mutex_lock(&power->power_notify_lock);
+	reinit_completion(&power->power_notify_done);
+
+	ret = mbox_send_message(power->power_chan, NULL);
+	if (ret < 0) {
+		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
+		goto out_unlock;
+	}
+
+	mbox_client_txdone(power->power_chan, ret);
+	timeout = wait_for_completion_timeout(&power->power_notify_done,
+					      msecs_to_jiffies(DCP_POWER_NOTIFY_TIMEOUT_MS));
+	if (!timeout) {
+		dev_err(power->dev, "IPCC power notification timed out\n");
+		ret = -ETIMEDOUT;
+	} else {
+		ret = 0;
+	}
+
+out_unlock:
+	mutex_unlock(&power->power_notify_lock);
+	return ret;
+}
+
+static struct dcp_power *dcp_power_get_from_vdev(struct device *dev)
+{
+	struct device *power_dev;
+	struct dcp_power *power;
+
+	if (!dev->parent || !dev->parent->parent)
+		return ERR_PTR(-ENODEV);
+
+	power_dev = dev->parent->parent;
+	power = dev_get_drvdata(power_dev);
+	if (!power)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	return power;
+}
+
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+	unsigned long flags;
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (power->shutting_down) {
+		spin_unlock_irqrestore(&power->irq_lock, flags);
+		return -ESHUTDOWN;
+	}
+	power->resp_vq = vq;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	return 0;
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_power_suspend(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = enable_irq_wake(power->power_notify_irq);
+	if (ret)
+		return ret;
+	power->irq_wake_enabled = true;
+
+	ret = dcp_power_send_notify(power);
+	if (ret) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+
+static int dcp_power_resume(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = dcp_power_send_notify(power);
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+#endif
+
+static const struct dev_pm_ops dcp_power_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(dcp_power_suspend, dcp_power_resume)
+};
+
+static int dcp_power_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *virtio_np;
+	struct dcp_power *power;
+	int ret;
+
+	power = devm_kzalloc(dev, sizeof(*power), GFP_KERNEL);
+	if (!power)
+		return -ENOMEM;
+
+	power->dev = dev;
+	init_completion(&power->power_notify_done);
+	mutex_init(&power->power_notify_lock);
+	spin_lock_init(&power->irq_lock);
+
+	power->client.dev = dev;
+	power->client.tx_block = false;
+	power->client.tx_tout = 0;
+	power->client.knows_txdone = true;
+
+	power->power_chan = mbox_request_channel(&power->client, 0);
+	if (IS_ERR(power->power_chan))
+		return dev_err_probe(dev, PTR_ERR(power->power_chan),
+				     "failed to get DCP power mailbox\n");
+
+	ret = devm_add_action_or_reset(dev, dcp_power_mbox_release,
+				       power->power_chan);
+	if (ret)
+		return ret;
+
+	power->power_notify_irq = platform_get_irq(pdev, 0);
+	if (power->power_notify_irq < 0)
+		return dev_err_probe(dev, power->power_notify_irq,
+				     "failed to get DCP power notification IRQ\n");
+
+	ret = devm_request_irq(dev, power->power_notify_irq, dcp_power_irq, 0,
+			       dev_name(dev), power);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to request DCP power notification IRQ\n");
+
+	if (of_get_available_child_count(dev->of_node) != 1) {
+		dev_err(dev, "expected exactly one VirtIO-MMIO child\n");
+		return -EINVAL;
+	}
+
+	virtio_np = of_get_next_available_child(dev->of_node, NULL);
+	if (!virtio_np)
+		return -ENODEV;
+
+	if (!of_device_is_compatible(virtio_np, "virtio,mmio")) {
+		dev_err(dev, "DCP child must be compatible with virtio,mmio\n");
+		ret = -EINVAL;
+		goto err_put_node;
+	}
+
+	/*
+	 * Wake DCP before registering the VirtIO-MMIO child, whose probe reads
+	 * the device registers.
+	 */
+	ret = dcp_power_send_notify(power);
+	if (ret)
+		goto err_put_node;
+
+	platform_set_drvdata(pdev, power);
+	power->virtio_pdev = of_platform_device_create(virtio_np, NULL, dev);
+	of_node_put(virtio_np);
+	if (!power->virtio_pdev) {
+		dev_err(dev, "failed to create VirtIO-MMIO child device\n");
+		platform_set_drvdata(pdev, NULL);
+		return -ENODEV;
+	}
+
+	return 0;
+
+err_put_node:
+	of_node_put(virtio_np);
+	return ret;
+}
+
+static void dcp_power_remove(struct platform_device *pdev)
+{
+	struct dcp_power *power = platform_get_drvdata(pdev);
+	unsigned long flags;
+
+	/* Unbind VirtIO and its function driver while IPCC is still available. */
+	if (power->virtio_pdev)
+		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	power->shutting_down = true;
+	power->resp_vq = NULL;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+}
+
+static const struct of_device_id dcp_power_of_match[] = {
+	{ .compatible = "qcom,dcp-power" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dcp_power_of_match);
+
+static struct platform_driver dcp_power_driver = {
+	.probe = dcp_power_probe,
+	.remove = dcp_power_remove,
+	.driver = {
+		.name = "qcom-dcp-power",
+		.of_match_table = dcp_power_of_match,
+		.pm = pm_sleep_ptr(&dcp_power_pm_ops),
+	},
+};
+
+int dcp_power_register(void)
+{
+	return platform_driver_register(&dcp_power_driver);
+}
+
+void dcp_power_unregister(void)
+{
+	platform_driver_unregister(&dcp_power_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.h b/drivers/gpu/drm/msm/dcp/dcp_power.h
new file mode 100644
index 000000000000..791e401c3144
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_POWER_H__
+#define __DCP_POWER_H__
+
+struct device;
+struct virtqueue;
+
+int dcp_power_register(void);
+void dcp_power_unregister(void);
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq);
+
+#endif /* __DCP_POWER_H__ */

-- 
2.43.0

