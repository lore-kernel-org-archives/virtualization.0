Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611350;
	b=2vR6zLjZ3eyvUbWXZrN5iyll2RaGHVvjaUACbhBKPjyUBfJ5hiGVu2x8qpSNicF3bafX
	 q/j8VUurISysGEfm5kmNZ9A9W8dsvByax7deeDcl9j6TIzQFuSfpO/V55hyljPZwAU4tc
	 WNcxJUEToB9UUWCiqlhLAGI7gxkz2Gtnp1rIaWsWWDWvh755HF+RtG4tVkLCWr1q6vE4y
	 3SIO2Db37pMbIGI+xgTyF/Hi2RcMfi9NfLpotKq6z/qppTvfAPQN/nJKl+4s/QUTZ4BpU
	 JMdr+siZBJJaq4mtuPYq0pEDlXmUvFM0NGqpvDCEcgISrUgWZDrO7qN83dtynHThkLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DUyrqzF4vCeKNPNTSS0FdLbp5wfe1NvsvkMdV7w7TMA=;
	b=jCtfJwyFEr23u8A780Ylvi+FplP7E9j/nWZsXqil9EEXmjRtsGxRZWUcdXKs2RQGaiXl
	 hQWIAxnu/lfwFU05D4dW4gDORoqZMxzcUxfc/m28sjnVug+rWxUOgfZecYhr79ie/paPQ
	 +rZN/ThyzGNES7lR4j8LdfUUUhuqQj8TqZWuzxfRLLpEcsVoR8El8we7gdViktlf+ZQBb
	 nTxyR3/embJJWH5yzHtFXjOYmh0WgimlBFA8TuzQ7ogE28NCWn6Vhdi5YP+0m+DfPJzEE
	 Ptl6m4xHRvLz7sZZyxB7CWkMiO9pYh4x/QNmORA0edNh2VOOXaC610ejELcicSToM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RubYQQTi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jp2Gm8op;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561BB606A683
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RubYQQTi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jp2Gm8op
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbRMx3608674
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUyrqzF4vCeKNPNTSS0FdLbp5wfe1NvsvkMdV7w7TMA=; b=RubYQQTiblT24AKo
	dRsEw4oKXKnf2UUK/yH83uIWfFu4ORoQRhsXfQWEenRhJhwfHEk8O7dpcn3aTHfF
	u3tVkdjjT7h4dw8RtJcPJbHYLp5z0rK+2M7zk2yhYi3Jz3uvwh3JSenEB3lZl/51
	d3lo10x1cq/H5CFmtAcpB+Vy/Ar+DrhvyJ1LJ5xKrEThwzZsNUYwBmKwO8bf4ALC
	gLFjXMp+h0goV+aSRieEIeIjLioilZ5JpXrZkvt4uOH6P+Lb9SgqVfyrSVno9izO
	Yg1uB1p+c3Bi5UYbr0FXQse51gSKHmBydaMWSlsSiiABDMnROJ7g/0xKet93GNSF
	cBgNzA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bce26e95d6so517804a91.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611348; x=1799216148; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUyrqzF4vCeKNPNTSS0FdLbp5wfe1NvsvkMdV7w7TMA=;
        b=Jp2Gm8op8arxSfRgxzGKWF/bQ0a3+ZPzAxUKJPETJB2XITu9osVh1QF3s+ttxavHRK
         qdN+o5om6LQIfsRU7aZ62PqsNdBzFjdmhrFEgDNowux3YPlNZZ8zvyqhPNXhxtq5fuHA
         9vdZxuMM4OT4HfGm7fqupvsdwd74M6NEVpTMdfbEpUxLkH10V4lCqPJr4otNmmTfkMeQ
         ujWaY0EI6ysaDt01QsdWmEHQIYJfJS8tnBNViDZtdZ29UWY7y3zdZ91Vi5470TEOiUd7
         DlYngW4AIeXYpDyyn1qhbiCnmJHBs4nnpdMCciOo66yfQ0AKc4hcjz7AaK6L3lpBVppo
         +sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611348; x=1799216148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUyrqzF4vCeKNPNTSS0FdLbp5wfe1NvsvkMdV7w7TMA=;
        b=p8xeORGPxgs+j/m6DmOzZwmAG3F5ALKeecCIXAdBSZKJVQ5vBz1o5C3jq0+RH4FTE+
         c/ACygmFNkg6BtvIJHqG///KdTTBXTr+O+4h+5g9RnyN9zDIdnPEnVl2ofpbFZzFQpmN
         /C2mL88izVKLiT2cfAiojG/PNd3eDxZ1mLEUxou2xWMwLAC/vEpUj0DBjv2ZI2NBt6hl
         gOrI+U2ZX31sJGuviouVqb3Bvm0w/JKCa2ApBp667BAT5zd3SyrkYWymS41lOOUXFhUx
         clr9TBty6Rb/jnYClE1wQYjjjiwFM6RzLKm0ToBeCI1EIKEbaGWHrPhbU61Jk/KFhjAv
         n88w==
X-Forwarded-Encrypted: i=1; AL+hErEJvV5+lTWMnRJjSn5Ftk0Z+3IHy4HjkJG012UdsfA6YUfvAJ2y2/QfMF5nx3rRPaUk7XUrgfm63ynXY84q+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2MvKMgj+09kxy5dc0E+5ptMg08tRIqb5fLlpeHJh3B08lm2DL
	v2TlsR0JjWXn0kKjBQGt6A0XhTdWUC+sgoyJpTAxbai87YZ0P78ZAOWafM511dcms/glXF9rQHO
	ykua2HqeCn6l1ALnXH/xp+oovwR/RgDGPvY7SD27TuPdT657CfKBLo78rwD5WPSLOQqA/6Q==
X-Gm-Gg: AZFdTZe22/JRPpKMQW4DhL8eoO2yEGvyJRCzpFRyg3bwG9iL27jkrdIyUlxxaY0H8X/
	au6B1qdnrdi1bIg66DeXxYTycnnZaC9t6FswA2LEGMyEf5GbJsSrJ6nJFPVx57HkENGHwgzz698
	b2tWO1OmYMjPvjoABK4Op8svt76Oz8B0Bk1zTb9btyGsZUghCPwOuf67iAJLDNF0BfBeuI8/MX0
	uOhH3XzcB1HHA7EQv3vX+4p+S7l1z5VErn0soqD2bFMNoY29vvRKqKl+78uIMjER6RlnxWRXWOh
	l0Jr7dxtUGbeLESGjmdlf/eN1UfLgkuLPlMhcbHFm740X5fubwP4xGH5VidekhKHQlA6hIdbpQe
	8u8SWAYmS1+yQQrCAvUCA6jEOqjIoLCMCojp1ahuoEY68JI3VzlKVbA+0eEuVxhKcFn2t5ABeps
	QS8RORJXBzBWMlE1gQyh4=
X-Received: by 2002:a17:90b:1847:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3bbbaeb5854mr20775254a91.1.1798611347161;
        Tue, 29 Dec 2026 22:15:47 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3bbbaeb5854mr20775185a91.1.1798611346514;
        Tue, 29 Dec 2026 22:15:46 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:46 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:50 +0530
Subject: [PATCH v5 16/25] drm/msm/dcp: Add DCP DSI host and panel support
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-16-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=35177;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=8G9npnrKEQbUGtvnZbY2zBEp/sBtO9OoNE37Td9mVwE=;
 b=kKxXAIQHf3CRatJG4k0xmZFSouQ7TcXpTMMvkphdPVVrPUVxdYPEuY5Qfid/eyv1Asmqny5Lt
 R35zxJjt9o3BR/qM8RiWAmlDhGOn25NdraT51u6B5Vvw3nyzN6B/yRU
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX11sRPA4aFeIR
 2r34IxUaD+mTdDlZvEANXnWp0gEXoT/ka05u0z2QCOBKuaJ3Xy3Upr8VF5siaRdGinClMj0bj7r
 o5wjCVlhWyra2BG79bP3oJ8pmEMD9qk=
X-Proofpoint-ORIG-GUID: 70xVK7T2BxNhQxN_2I7w2gjTwW8ornFw
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a194 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=4H_Oo4o1Egwn45UshiYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/uIYZRLoCHj7
 sytJedIQ4RuALMBdaFt2yFv9vg3lZc9aCvULA50LQvq4Hm6yKVl7bn2Y4tm6ZavXb5Kn0388v35
 ha1ucCHOqFlT9xFoLXItjJUaaqNL82ag8iGNbX5U2j7V0a5v8PsO0jP7LeDPwu/EAv/j5kDSvhE
 4a6AMAYFrmFJQSz4u4pQWBC8ThrhywBIJLgCJfqyyKWLYOlyCuRT7wwnvHv1dx4S2L6UZp9/H/9
 HiflDQ+F2DLo9A11AWFroS6/SMvSiTvXkcx6IywkdgmHLzvfZi84KZa4O1u50B7YC+0r2kRCPso
 zaOrOaAxVcSD4DmJCc9o+sIi0XzUD6jzKqw43uBFlIFs/bwATB85ovLk/ygbTQDAF44fEKVseoq
 SP+q6abQDFUDObXop+GN5CdZvEwZ1Yf3+09E1e9MviFHo7nnzqaLQ/9ELEE6C8E2P2XE4kkLATy
 CEUZKAz/WSXVFEGRuIA==
X-Proofpoint-GUID: 70xVK7T2BxNhQxN_2I7w2gjTwW8ornFw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Expose the DCP DSI host and panel as DRM-facing objects. The DCP
display path needs a host, panel configuration, bridge state, DSC
setup, DCS transfer buffers, and panel lifetime management before it
can drive a physical display.

Implement the MIPI DSI host, panel-device support, bridge state,
DSC configuration, DCS transfers, and DSI buffer management.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile             |    1 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c | 1042 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h |   75 +++
 3 files changed, 1118 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 795f70f65b22..ddda5f665462 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -77,6 +77,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_crtc.o \
 	dcp/dcp_dpu_kms.o \
 	dcp/dcp_plane.o \
+	dcp/dcp_dsi_bridge.o \
 	dcp/dcp_hfi_core.o \
 	dcp/dcp_hfi_crtc.o \
 	dcp/dcp_hfi_dsi.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c
new file mode 100644
index 000000000000..81957e06cf88
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c
@@ -0,0 +1,1042 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP DSI bridge driver.
+ *
+ * Implements a DRM bridge for DSI displays in the DCP firmware-delegated
+ * architecture. DCP firmware owns the DSI PHY and controller; this driver
+ * uses HFI commands to configure DSI parameters rather than direct register
+ * writes.
+ */
+
+#include <linux/component.h>
+#include <linux/cleanup.h>
+#include <linux/dma-mapping.h>
+#include <linux/iommu.h>
+#include <linux/jiffies.h>
+#include <linux/math64.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+
+#include <drm/display/drm_dsc.h>
+#include <drm/display/drm_dsc_helper.h>
+#include <drm/drm_atomic_helper.h>
+#include <drm/drm_bridge.h>
+#include <drm/drm_connector.h>
+#include <drm/drm_encoder.h>
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_of.h>
+
+#include <video/mipi_display.h>
+
+#include "dcp_crtc.h"
+#include "dcp_dsi_bridge.h"
+#include "dcp_dpu_kms.h"
+#include "dcp_hfi.h"
+#include "hfi/hfi_defs_panel.h"
+
+struct dcp_dsi_topology_state {
+	u32 topology_mixer_count;
+	u32 topology_enc_count;
+	u32 topology_intf_count;
+};
+
+struct dcp_dsi_bridge_state {
+	struct drm_bridge_state base;
+	struct dcp_dsi_topology_state topology;
+	struct drm_dsc_config dsc;
+	int prepare_error;
+};
+
+#define to_dcp_dsi_bridge_state(s) \
+	container_of(s, struct dcp_dsi_bridge_state, base)
+
+static struct dcp_dsi_bridge_state *
+dcp_dsi_bridge_get_state(struct dcp_dsi_bridge *bridge)
+{
+	return to_dcp_dsi_bridge_state(drm_priv_to_bridge_state(bridge->bridge.base.state));
+}
+
+static struct drm_bridge_state *
+dcp_dsi_bridge_atomic_create_state(struct drm_bridge *bridge)
+{
+	struct dcp_dsi_bridge_state *state;
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+
+	state = kzalloc_obj(*state);
+	if (!state)
+		return ERR_PTR(-ENOMEM);
+
+	__drm_atomic_helper_bridge_state_init(&state->base, bridge);
+	state->topology.topology_mixer_count =
+		dsi_bridge->hfi_config.topology_mixer_count;
+	state->topology.topology_enc_count =
+		dsi_bridge->hfi_config.topology_enc_count;
+	state->topology.topology_intf_count =
+		dsi_bridge->hfi_config.topology_intf_count;
+	mutex_lock(&dsi_bridge->dsi_lock);
+	if (dsi_bridge->dsi_device && dsi_bridge->dsi_device->dsc)
+		state->dsc = *dsi_bridge->dsi_device->dsc;
+	mutex_unlock(&dsi_bridge->dsi_lock);
+
+	return &state->base;
+}
+
+static struct drm_bridge_state *
+dcp_dsi_bridge_atomic_duplicate_state(struct drm_bridge *bridge)
+{
+	struct dcp_dsi_bridge_state *state, *old_state;
+
+	if (WARN_ON(!bridge->base.state))
+		return NULL;
+
+	state = kzalloc_obj(*state);
+	if (!state)
+		return NULL;
+
+	old_state = to_dcp_dsi_bridge_state(drm_priv_to_bridge_state(bridge->base.state));
+	__drm_atomic_helper_bridge_duplicate_state(bridge, &state->base);
+	state->topology = old_state->topology;
+	state->dsc = old_state->dsc;
+	return &state->base;
+}
+
+static void dcp_dsi_bridge_atomic_destroy_state(struct drm_bridge *bridge,
+						struct drm_bridge_state *bridge_state)
+{
+	kfree(to_dcp_dsi_bridge_state(bridge_state));
+}
+
+static void
+dcp_dsi_bridge_build_hfi_config(const struct dcp_dsi_hfi_config *base_cfg,
+				const struct dcp_dsi_bridge_state *state,
+				bool has_dsc,
+				struct dcp_dsi_hfi_config *cfg)
+{
+	*cfg = *base_cfg;
+	cfg->topology_mixer_count = state->topology.topology_mixer_count;
+	cfg->topology_enc_count = state->topology.topology_enc_count;
+	cfg->topology_intf_count = state->topology.topology_intf_count;
+	cfg->dsc = has_dsc ? &state->dsc : NULL;
+}
+
+static void dcp_dsi_host_dev_release(struct device *dev)
+{
+	of_node_put(dev->of_node);
+}
+
+static u64 dcp_dsi_link_clock(enum mipi_dsi_pixel_format format,
+			      u32 lanes, u32 hs_rate,
+			      const struct dcp_dsi_hfi_config *cfg,
+			      const struct drm_display_mode *mode)
+{
+	int bpp;
+	u32 bpp_x16;
+
+	bpp = mipi_dsi_pixel_format_to_bpp(format);
+	if (bpp < 0)
+		return 0;
+
+	bpp_x16 = cfg->dsc && cfg->dsc->bits_per_pixel ?
+		cfg->dsc->bits_per_pixel : bpp << 4;
+
+	if (hs_rate)
+		return hs_rate;
+
+	if (!lanes)
+		return 0;
+
+	return div_u64((u64)mode->clock * 1000 * bpp_x16, lanes * 16);
+}
+
+static const struct component_ops dcp_dsi_component_ops;
+
+static int dcp_dsi_host_attach(struct mipi_dsi_host *host,
+			       struct mipi_dsi_device *dsi)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_host(host);
+	int ret;
+
+	if (!dsi->lanes || dsi->lanes > 4)
+		return -EINVAL;
+
+	switch (dsi->format) {
+	case MIPI_DSI_FMT_RGB888:
+	case MIPI_DSI_FMT_RGB666:
+	case MIPI_DSI_FMT_RGB666_PACKED:
+	case MIPI_DSI_FMT_RGB565:
+	case MIPI_DSI_FMT_RGB101010:
+		break;
+	default:
+		dev_err(&dsi->dev, "unsupported pixel format %u\n", dsi->format);
+		return -EINVAL;
+	}
+
+	mutex_lock(&dsi_bridge->dsi_lock);
+	dsi_bridge->dsi_device = dsi;
+	mutex_unlock(&dsi_bridge->dsi_lock);
+
+	ret = component_add(&dsi_bridge->dsi_host_dev,
+			    &dcp_dsi_component_ops);
+	if (ret) {
+		/* MIPI DSI detach is not called when attach fails. */
+		mutex_lock(&dsi_bridge->dsi_lock);
+		dsi_bridge->dsi_device = NULL;
+		mutex_unlock(&dsi_bridge->dsi_lock);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int dcp_dsi_host_detach(struct mipi_dsi_host *host,
+			       struct mipi_dsi_device *dsi)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_host(host);
+
+	component_del(&dsi_bridge->dsi_host_dev, &dcp_dsi_component_ops);
+	mutex_lock(&dsi_bridge->dsi_lock);
+	dsi_bridge->dsi_device = NULL;
+	mutex_unlock(&dsi_bridge->dsi_lock);
+	return 0;
+}
+
+static ssize_t dcp_dsi_host_transfer(struct mipi_dsi_host *host,
+				     const struct mipi_dsi_msg *msg)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_host(host);
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	u32 session_id;
+	bool temporary_session = false;
+	ssize_t ret;
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	if (!dsi_bridge->dcs_tx_buf)
+		return -ENODEV;
+
+	/* Serialize DCS transfers */
+	guard(mutex)(&dsi_bridge->dcs_lock);
+
+	if (dsi_bridge->session_open) {
+		session_id = dsi_bridge->session_id;
+	} else {
+		/*
+		 * mipi_dsi_host_ops::transfer() may be called while the host is
+		 * disabled. Open a transaction-only DCP session in that case;
+		 * atomic_pre_enable() will create the full display session later.
+		 */
+		ret = dcp_hfi_display_enable(kms->hfi, dsi_bridge->intf_idx,
+					     dsi_bridge->fw_display_id,
+					     &session_id);
+		if (ret)
+			return ret;
+
+		temporary_session = true;
+	}
+
+	ret = dcp_hfi_dcs_transfer(kms->hfi, session_id, msg,
+				   dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova,
+				   dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova, 0,
+				   dsi_bridge->hfi_config.ctrl_indices[0]);
+	if (temporary_session) {
+		int cleanup_ret = dcp_hfi_display_disable(kms->hfi, session_id);
+
+		if (!cleanup_ret)
+			cleanup_ret = dcp_hfi_display_post_disable(kms->hfi, session_id);
+
+		if (ret >= 0 && cleanup_ret)
+			ret = cleanup_ret;
+	}
+	if (ret < 0)
+		dev_warn(kms->pm_dev,
+			 "INTF%u: live DCS command transfer failed: %zd\n",
+			 dsi_bridge->intf_idx, ret);
+
+	return ret;
+}
+
+static int dcp_dsi_component_bind(struct device *dev,
+				  struct device *master, void *data)
+{
+	struct dcp_dsi_bridge *dsi_bridge =
+		container_of(dev, struct dcp_dsi_bridge, dsi_host_dev);
+	struct drm_bridge *bridge;
+	int ret;
+
+	/* Follow the DSI host's output graph to an external DSI bridge. */
+	bridge = of_drm_get_bridge_by_endpoint(dsi_bridge->dsi_host_dev.of_node,
+					       1, 0);
+	if (!IS_ERR(bridge)) {
+		dsi_bridge->downstream_bridge = bridge;
+		dsi_bridge->downstream_bridge_ref = true;
+		return 0;
+	}
+
+	ret = PTR_ERR(bridge);
+	if (ret != -ENODEV)
+		return ret;
+
+	/* Fall back to the DCP INTF graph for directly attached panels. */
+	dsi_bridge->downstream_bridge =
+		devm_drm_of_get_bridge(dev, dsi_bridge->dcp_np,
+				       dsi_bridge->intf_idx, 0);
+	if (IS_ERR(dsi_bridge->downstream_bridge)) {
+		int ret = PTR_ERR(dsi_bridge->downstream_bridge);
+
+		dsi_bridge->downstream_bridge = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
+static void dcp_dsi_component_unbind(struct device *dev,
+				     struct device *master, void *data)
+{
+	struct dcp_dsi_bridge *dsi_bridge =
+		container_of(dev, struct dcp_dsi_bridge, dsi_host_dev);
+
+	if (dsi_bridge->downstream_bridge_ref)
+		drm_bridge_put(dsi_bridge->downstream_bridge);
+	dsi_bridge->downstream_bridge_ref = false;
+	dsi_bridge->downstream_bridge = NULL;
+}
+
+static const struct component_ops dcp_dsi_component_ops = {
+	.bind = dcp_dsi_component_bind,
+	.unbind = dcp_dsi_component_unbind,
+};
+
+static const struct mipi_dsi_host_ops dcp_dsi_host_ops = {
+	.attach   = dcp_dsi_host_attach,
+	.detach   = dcp_dsi_host_detach,
+	.transfer = dcp_dsi_host_transfer,
+};
+
+static int dcp_dsi_bridge_attach(struct drm_bridge *bridge,
+				 struct drm_encoder *encoder,
+				 enum drm_bridge_attach_flags flags)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	struct drm_bridge *downstream_bridge;
+	int ret;
+
+	downstream_bridge = dsi_bridge->downstream_bridge;
+	if (!downstream_bridge)
+		return -EPROBE_DEFER;
+
+	ret = drm_bridge_attach(encoder, downstream_bridge, bridge, flags);
+	if (ret) {
+		drm_err(bridge->dev,
+			"INTF%u: downstream bridge attach failed: %d\n",
+			dsi_bridge->intf_idx, ret);
+		return ret;
+	}
+
+	drm_dbg_driver(dsi_bridge->kms->dev,
+		       "INTF%u: downstream bridge attached\n",
+		       dsi_bridge->intf_idx);
+
+	return 0;
+}
+
+static u32 dcp_dsi_bridge_get_mixer_count(const struct dcp_dsi_hfi_config *cfg,
+					  const struct drm_display_mode *mode)
+{
+	u32 mixer_count = cfg->topology_mixer_count;
+
+	if (!mixer_count)
+		mixer_count = 1;
+
+	if (cfg->dsc) {
+		const struct drm_dsc_config *dsc = cfg->dsc;
+
+		if (dsc->slice_count)
+			mixer_count = dsc->slice_count;
+		else if (dsc->slice_width && mode->hdisplay)
+			mixer_count = DIV_ROUND_UP(mode->hdisplay,
+						   dsc->slice_width);
+	}
+
+	return mixer_count;
+}
+
+static void dcp_dsi_bridge_publish_session(struct dcp_dsi_bridge *dsi_bridge)
+{
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	struct drm_crtc *crtc;
+
+	crtc = dcp_dpu_kms_get_crtc(kms, dsi_bridge->fw_display_id);
+	if (crtc)
+		dcp_crtc_set_session(crtc, dsi_bridge->session_id);
+	else
+		drm_err(kms->dev, "INTF%u: no CRTC for session %u\n",
+			dsi_bridge->intf_idx, dsi_bridge->session_id);
+}
+
+static void dcp_dsi_bridge_clear_session(struct dcp_dsi_bridge *dsi_bridge)
+{
+	struct drm_crtc *crtc;
+
+	crtc = dcp_dpu_kms_get_crtc(dsi_bridge->kms, dsi_bridge->fw_display_id);
+	if (crtc)
+		dcp_crtc_clear_session(crtc);
+}
+
+static int dcp_dsi_bridge_setup_dsc(struct drm_dsc_config *dsc,
+				    const struct drm_display_mode *mode)
+{
+	enum drm_dsc_params_type params_type;
+	int ret;
+
+	dsc->pic_width = mode->hdisplay;
+	dsc->pic_height = mode->vdisplay;
+	dsc->convert_rgb = !dsc->native_422 && !dsc->native_420;
+	dsc->slice_chunk_size = DIV_ROUND_UP(dsc->slice_width *
+					dsc->bits_per_pixel, 8 * 16);
+	dsc->simple_422 = 0;
+	dsc->vbr_enable = 0;
+
+	if (dsc->dsc_version_major != 1)
+		return -EOPNOTSUPP;
+
+	switch (dsc->dsc_version_minor) {
+	case 1:
+		if (dsc->native_422 || dsc->native_420)
+			return -EOPNOTSUPP;
+		params_type = DRM_DSC_1_1_PRE_SCR;
+		break;
+	case 2:
+		if (dsc->native_422)
+			params_type = DRM_DSC_1_2_422;
+		else if (dsc->native_420)
+			params_type = DRM_DSC_1_2_420;
+		else
+			params_type = DRM_DSC_1_2_444;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	drm_dsc_set_const_params(dsc);
+	drm_dsc_set_rc_buf_thresh(dsc);
+	ret = drm_dsc_setup_rc_params(dsc, params_type);
+	if (ret)
+		return ret;
+
+	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
+	dsc->line_buf_depth = dsc->bits_per_component + 1;
+	ret = drm_dsc_compute_rc_parameters(dsc);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+int dcp_dsi_bridge_prepare_session(struct dcp_dsi_bridge *dsi_bridge,
+				   const struct drm_display_mode *mode)
+{
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	struct dcp_dsi_bridge_state *state;
+	struct dcp_dsi_hfi_config cfg;
+	struct mipi_dsi_device *dsi;
+	u64 link_clock;
+	bool has_dsc;
+	int ret;
+	u32 opened_session_id;
+
+	if (!mode)
+		return -ENODEV;
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	if (dsi_bridge->session_open)
+		return 0;
+
+	mutex_lock(&dsi_bridge->dsi_lock);
+	dsi = dsi_bridge->dsi_device;
+	if (!dsi) {
+		mutex_unlock(&dsi_bridge->dsi_lock);
+		return -ENODEV;
+	}
+
+	state = dcp_dsi_bridge_get_state(dsi_bridge);
+	dsi_bridge->session_id = dsi_bridge->fw_display_id;
+	has_dsc = dsi->dsc;
+	dcp_dsi_bridge_build_hfi_config(&dsi_bridge->hfi_config, state,
+					has_dsc, &cfg);
+	/* Publish checked DSC values for the panel's PPS command. */
+	if (has_dsc)
+		*dsi->dsc = state->dsc;
+	link_clock = dcp_dsi_link_clock(dsi->format, dsi->lanes, dsi->hs_rate,
+					&cfg, mode);
+
+	ret = dcp_hfi_dsi_configure(kms->hfi, dsi_bridge->dsi_idx, mode, dsi,
+				    &cfg);
+	mutex_unlock(&dsi_bridge->dsi_lock);
+	if (ret) {
+		drm_err(kms->dev, "INTF%u: HFI PANEL_INIT failed: %d\n",
+			dsi_bridge->intf_idx, ret);
+		goto err_clear_session;
+	}
+
+	if (mode->clock) {
+		ret = dcp_hfi_display_set_mode(kms->hfi,
+					       dsi_bridge->session_id,
+					       mode, link_clock);
+		if (ret) {
+			drm_err(kms->dev, "INTF%u: HFI SET_MODE failed: %d\n",
+				dsi_bridge->intf_idx, ret);
+			goto err_clear_session;
+		}
+	} else {
+		drm_warn(kms->dev, "INTF%u: no valid mode, skipping SET_MODE\n",
+			 dsi_bridge->intf_idx);
+	}
+
+	ret = dcp_hfi_display_enable(kms->hfi, dsi_bridge->intf_idx,
+				     dsi_bridge->fw_display_id,
+				     &opened_session_id);
+	if (ret) {
+		drm_err(kms->dev, "INTF%u: HFI DISPLAY_ENABLE failed: %d\n",
+			dsi_bridge->intf_idx, ret);
+		goto err_clear_session;
+	}
+
+	dsi_bridge->session_id = opened_session_id;
+	dsi_bridge->session_open = true;
+	dcp_dsi_bridge_publish_session(dsi_bridge);
+	drm_dbg_driver(kms->dev, "INTF%u: session prepared (session_id=%u)\n",
+		       dsi_bridge->intf_idx, dsi_bridge->session_id);
+	return 0;
+
+err_clear_session:
+	dsi_bridge->session_id = 0;
+	dsi_bridge->session_open = false;
+	dcp_dsi_bridge_clear_session(dsi_bridge);
+	return ret;
+}
+
+static void dcp_dsi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					     struct drm_atomic_commit *state)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	int ret;
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	ret = dsi_bridge->session_open ? 0 : -ENODEV;
+	dcp_dsi_bridge_get_state(dsi_bridge)->prepare_error = ret;
+	if (ret)
+		drm_err(bridge->dev, "INTF%u: session prepare failed: %d\n",
+			dsi_bridge->intf_idx, ret);
+}
+
+static void dcp_dsi_bridge_atomic_enable(struct drm_bridge *bridge,
+					 struct drm_atomic_commit *state)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	int ret;
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	drm_dbg_driver(kms->dev,
+		       "INTF%u: bridge atomic_enable (session_id=%u)\n",
+		       dsi_bridge->intf_idx, dsi_bridge->session_id);
+
+	if (dcp_dsi_bridge_get_state(dsi_bridge)->prepare_error ||
+	    !dsi_bridge->session_open)
+		return;
+
+	ret = dcp_hfi_display_post_enable(kms->hfi, dsi_bridge->session_id);
+	if (ret) {
+		drm_err(bridge->dev,
+			"INTF%u: HFI DISPLAY_POST_ENABLE failed: %d\n",
+			dsi_bridge->intf_idx, ret);
+		goto err_disable;
+	}
+
+	dcp_dsi_bridge_publish_session(dsi_bridge);
+	ret = dcp_hfi_display_event_register(kms->hfi, dsi_bridge->session_id,
+					     HFI_EVENT_FRAME_SCAN_START);
+	if (ret)
+		goto err_disable;
+
+	ret = dcp_hfi_display_event_register(kms->hfi, dsi_bridge->session_id,
+					     HFI_EVENT_FRAME_SCAN_COMPLETE);
+	if (ret)
+		goto err_deregister_scan_start;
+
+	drm_dbg_driver(bridge->dev,
+		       "INTF%u: enable complete (session_id=%u)\n",
+		       dsi_bridge->intf_idx, dsi_bridge->session_id);
+	return;
+
+err_deregister_scan_start:
+	dcp_hfi_display_event_deregister(kms->hfi, dsi_bridge->session_id,
+					 HFI_EVENT_FRAME_SCAN_START);
+err_disable:
+	drm_err(bridge->dev,
+		"INTF%u: bridge enable failed; rolling back session\n",
+		dsi_bridge->intf_idx);
+	ret = dcp_hfi_display_disable(kms->hfi, dsi_bridge->session_id);
+	if (ret)
+		drm_warn(bridge->dev,
+			 "INTF%u: rollback DISPLAY_DISABLE failed: %d\n",
+			 dsi_bridge->intf_idx, ret);
+	ret = dcp_hfi_display_post_disable(kms->hfi, dsi_bridge->session_id);
+	if (ret)
+		drm_warn(bridge->dev,
+			 "INTF%u: rollback DISPLAY_POST_DISABLE failed: %d\n",
+			 dsi_bridge->intf_idx, ret);
+	dsi_bridge->session_id = 0;
+	dsi_bridge->session_open = false;
+	dcp_dsi_bridge_clear_session(dsi_bridge);
+}
+
+static void dcp_dsi_bridge_atomic_disable(struct drm_bridge *bridge,
+					  struct drm_atomic_commit *state)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	int ret;
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	drm_dbg_driver(kms->dev,
+		       "INTF%u: atomic_disable (session_open=%d session_id=%u)\n",
+		       dsi_bridge->intf_idx, dsi_bridge->session_open,
+		       dsi_bridge->session_id);
+
+	if (!dsi_bridge->session_open)
+		return;
+
+	dcp_hfi_display_event_deregister(kms->hfi, dsi_bridge->session_id,
+					 HFI_EVENT_FRAME_SCAN_COMPLETE);
+	dcp_hfi_display_event_deregister(kms->hfi, dsi_bridge->session_id,
+					 HFI_EVENT_FRAME_SCAN_START);
+
+	ret = dcp_hfi_display_disable(kms->hfi, dsi_bridge->session_id);
+	if (ret)
+		drm_warn(bridge->dev, "INTF%u: HFI DISPLAY_DISABLE failed: %d\n",
+			 dsi_bridge->intf_idx, ret);
+}
+
+static void dcp_dsi_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					       struct drm_atomic_commit *state)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	int ret;
+
+	drm_dbg_driver(kms->dev,
+		       "INTF%u: atomic_post_disable\n",
+		       dsi_bridge->intf_idx);
+
+	guard(mutex)(&dsi_bridge->session_lock);
+	if (!dsi_bridge->session_open)
+		return;
+
+	ret = dcp_hfi_display_post_disable(kms->hfi, dsi_bridge->session_id);
+	if (ret)
+		drm_warn(bridge->dev,
+			 "INTF%u: HFI DISPLAY_POST_DISABLE failed: %d\n",
+			 dsi_bridge->intf_idx, ret);
+
+	dsi_bridge->session_id   = 0;
+	dsi_bridge->session_open = false;
+}
+
+static int dcp_dsi_bridge_atomic_check(struct drm_bridge *bridge,
+				       struct drm_bridge_state *bridge_state,
+				       struct drm_crtc_state *crtc_state,
+				       struct drm_connector_state *conn_state)
+{
+	struct dcp_dsi_bridge *dsi_bridge = to_dcp_dsi_bridge(bridge);
+	struct dcp_dsi_bridge_state *state =
+		to_dcp_dsi_bridge_state(bridge_state);
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	struct dcp_dsi_hfi_config cfg;
+	enum mipi_dsi_pixel_format format = MIPI_DSI_FMT_RGB888;
+	const struct drm_display_mode *mode = &crtc_state->adjusted_mode;
+	u32 mixer_count, bpc, lanes = 0, hs_rate = 0;
+	u64 link_clock = 0;
+	bool has_dsi, has_dsc;
+	int ret;
+
+	state->prepare_error = 0;
+	state->topology.topology_mixer_count =
+		dsi_bridge->hfi_config.topology_mixer_count;
+	state->topology.topology_enc_count =
+		dsi_bridge->hfi_config.topology_enc_count;
+	state->topology.topology_intf_count =
+		dsi_bridge->hfi_config.topology_intf_count;
+
+	if (!mode->clock || !drm_mode_vrefresh(mode))
+		return -EINVAL;
+
+	mutex_lock(&dsi_bridge->dsi_lock);
+	has_dsi = !!dsi_bridge->dsi_device;
+	has_dsc = has_dsi && dsi_bridge->dsi_device->dsc;
+	if (has_dsi) {
+		format = dsi_bridge->dsi_device->format;
+		lanes = dsi_bridge->dsi_device->lanes;
+		hs_rate = dsi_bridge->dsi_device->hs_rate;
+	}
+	if (has_dsi && !lanes) {
+		ret = -EINVAL;
+		goto unlock_dsi;
+	}
+
+	if (has_dsc) {
+		state->dsc = *dsi_bridge->dsi_device->dsc;
+		ret = dcp_dsi_bridge_setup_dsc(&state->dsc, mode);
+		if (ret)
+			goto unlock_dsi;
+	}
+	dcp_dsi_bridge_build_hfi_config(&dsi_bridge->hfi_config, state,
+					has_dsc, &cfg);
+	if (has_dsi) {
+		link_clock = dcp_dsi_link_clock(format, lanes, hs_rate, &cfg, mode);
+		if (!link_clock) {
+			ret = -EINVAL;
+			goto unlock_dsi;
+		}
+	}
+	mutex_unlock(&dsi_bridge->dsi_lock);
+
+	if (cfg.dsc) {
+		state->topology.topology_mixer_count =
+			dcp_dsi_bridge_get_mixer_count(&cfg, mode);
+		state->topology.topology_enc_count =
+			state->topology.topology_mixer_count;
+		state->topology.topology_intf_count = 1;
+	}
+
+	mixer_count = dcp_dsi_bridge_get_mixer_count(&cfg, mode);
+	bpc = cfg.dsc ? cfg.dsc->bits_per_component : 8;
+	dcp_crtc_set_topology_state(crtc_state, mixer_count, bpc);
+
+	if (mode->hdisplay > kms->caps->max_width) {
+		drm_dbg_atomic(kms->dev,
+			       "INTF%u: mode width %d exceeds DCP max width %u\n",
+			       dsi_bridge->intf_idx, mode->hdisplay,
+			       kms->caps->max_width);
+		return -EINVAL;
+	}
+
+	if (has_dsi) {
+		ret = dcp_hfi_display_mode_validate(kms->hfi,
+						    dsi_bridge->fw_display_id,
+					    mode, link_clock);
+		if (ret)
+			return ret;
+	}
+	return 0;
+
+unlock_dsi:
+	mutex_unlock(&dsi_bridge->dsi_lock);
+	return ret;
+}
+
+static const struct drm_bridge_funcs dcp_dsi_bridge_funcs = {
+	.attach                  = dcp_dsi_bridge_attach,
+	.atomic_pre_enable       = dcp_dsi_bridge_atomic_pre_enable,
+	.atomic_enable           = dcp_dsi_bridge_atomic_enable,
+	.atomic_disable          = dcp_dsi_bridge_atomic_disable,
+	.atomic_post_disable     = dcp_dsi_bridge_atomic_post_disable,
+	.atomic_check            = dcp_dsi_bridge_atomic_check,
+	.atomic_create_state     = dcp_dsi_bridge_atomic_create_state,
+	.atomic_duplicate_state  = dcp_dsi_bridge_atomic_duplicate_state,
+	.atomic_destroy_state    = dcp_dsi_bridge_atomic_destroy_state,
+};
+
+#define DCP_DSI_DUAL_MAP_ALIGN	SZ_1K
+
+static int dcp_dsi_dual_map_buf(struct dcp_dpu_kms *kms,
+				struct device *dma_dev, void *cpu_addr,
+				dma_addr_t iova, size_t size, int prot)
+{
+	struct sg_table sgt = { 0 };
+	struct iommu_domain *domain;
+	ssize_t mapped;
+	int ret;
+
+	if (!kms->iommu_dev || !cpu_addr || !iova ||
+	    !IS_ALIGNED(iova, DCP_DSI_DUAL_MAP_ALIGN))
+		return -EINVAL;
+
+	domain = iommu_get_domain_for_dev(kms->iommu_dev);
+	if (!domain)
+		return -ENODEV;
+
+	size = PAGE_ALIGN(size);
+	ret = dma_get_sgtable(dma_dev, &sgt, cpu_addr, iova, size);
+	if (ret)
+		return ret;
+
+	mapped = iommu_map_sgtable(domain, iova, &sgt, prot);
+	if (mapped != size) {
+		if (mapped > 0)
+			iommu_unmap(domain, iova, mapped);
+		ret = mapped < 0 ? mapped : -EIO;
+		drm_err(kms->dev,
+			"failed to dual-map iova=%pad into iommu_dev domain: %zd\n",
+			&iova, mapped);
+		sg_free_table(&sgt);
+		return ret;
+	}
+
+	sg_free_table(&sgt);
+	return 0;
+}
+
+static void dcp_dsi_dual_unmap_buf(struct dcp_dpu_kms *kms, dma_addr_t iova,
+				   size_t size)
+{
+	struct iommu_domain *domain;
+
+	if (!kms->iommu_dev || !iova)
+		return;
+
+	domain = iommu_get_domain_for_dev(kms->iommu_dev);
+	if (!domain)
+		return;
+
+	iommu_unmap(domain, iova, PAGE_ALIGN(size));
+}
+
+static void dcp_dsi_init_hfi_config_defaults(struct dcp_dsi_hfi_config *cfg,
+					     u32 dsi_idx)
+{
+	memset(cfg, 0, sizeof(*cfg));
+
+	cfg->display_type = HFI_PANEL_DISPLAY_TYPE_BUILT_IN_0;
+	cfg->num_ctrls = 1;
+	cfg->ctrl_indices[0] = dsi_idx;
+	cfg->num_phys = 1;
+	cfg->phy_indices[0] = dsi_idx;
+
+	cfg->dma_trigger = HFI_PANEL_TRIGGER_SW;
+	cfg->stream_trigger = HFI_PANEL_TRIGGER_NONE;
+	cfg->te_dcs_command = 1;
+	cfg->wr_mem_start = 0x2C;
+	cfg->wr_mem_continue = 0x3C;
+
+	cfg->phy_type = HFI_PANEL_PHY_OLED;
+	cfg->bllp_eof_power_mode = true;
+	cfg->bllp_power_mode = true;
+	cfg->lane_map = 1;
+	cfg->color_order = 1;
+
+	cfg->jitter_numer = 4;
+	cfg->jitter_denom = 1;
+	cfg->dcs_tx_buf_size = DCP_DSI_DCS_TX_BUF_SIZE;
+
+	cfg->topology_mixer_count = 1;
+	cfg->topology_intf_count = 1;
+}
+
+struct drm_bridge *dcp_dsi_bridge_init(struct dcp_dpu_kms *kms,
+				       struct device_node *np,
+				       struct device_node *dcp_np,
+				       u32 intf_idx,
+				       u32 dsi_idx,
+				       u32 fw_display_id)
+{
+	struct dcp_dsi_bridge *dsi_bridge;
+	struct dcp_dsi_hfi_config *cfg;
+	struct device *dev = kms->pm_dev;
+	struct device *dma_dev = kms->hfi->dma_dev;
+	int ret;
+
+	dsi_bridge = devm_drm_bridge_alloc(dev, struct dcp_dsi_bridge,
+					   bridge, &dcp_dsi_bridge_funcs);
+	if (IS_ERR(dsi_bridge))
+		return ERR_CAST(dsi_bridge);
+
+	dsi_bridge->dcp_np        = of_node_get(dcp_np);
+	dsi_bridge->kms           = kms;
+	dsi_bridge->intf_idx      = intf_idx;
+	dsi_bridge->dsi_idx       = dsi_idx;
+	dsi_bridge->fw_display_id = fw_display_id;
+
+	mutex_init(&dsi_bridge->session_lock);
+	mutex_init(&dsi_bridge->dsi_lock);
+	mutex_init(&dsi_bridge->dcs_lock);
+
+	cfg = &dsi_bridge->hfi_config;
+	dcp_dsi_init_hfi_config_defaults(cfg, dsi_idx);
+
+	/*
+	 * Allocate the buffers for the firmware DMA domain here. The second
+	 * mapping into the display domain is deferred until msm_kms_init_vm()
+	 * has installed the final display IOMMU domain.
+	 */
+	dsi_bridge->dcs_tx_buf =
+		dma_alloc_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_TX_BUF_SIZE),
+				   &dsi_bridge->dcs_tx_iova, GFP_KERNEL);
+	if (!dsi_bridge->dcs_tx_buf) {
+		ret = -ENOMEM;
+		goto err_unwind_dma;
+	}
+
+	dsi_bridge->hfi_config.dcs_tx_dva = dsi_bridge->dcs_tx_iova;
+	dsi_bridge->hfi_config.dcs_tx_iova = dsi_bridge->dcs_tx_iova;
+
+	dsi_bridge->dcs_rx_buf =
+		dma_alloc_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_RX_BUF_SIZE),
+				   &dsi_bridge->dcs_rx_iova, GFP_KERNEL);
+	if (!dsi_bridge->dcs_rx_buf) {
+		ret = -ENOMEM;
+		goto err_unwind_dma;
+	}
+
+	device_initialize(&dsi_bridge->dsi_host_dev);
+	dsi_bridge->dsi_host_dev.release = dcp_dsi_host_dev_release;
+	dsi_bridge->dsi_host_dev.parent  = dev;
+	dsi_bridge->dsi_host_dev.of_node = of_node_get(np);
+	dev_set_name(&dsi_bridge->dsi_host_dev, "%pOFn", np);
+	dsi_bridge->dsi_host.ops = &dcp_dsi_host_ops;
+	dsi_bridge->dsi_host.dev = &dsi_bridge->dsi_host_dev;
+
+	ret = device_add(&dsi_bridge->dsi_host_dev);
+	if (ret) {
+		dev_err(dev,
+			"DSI%u: failed to add dsi_host_dev: %d\n", dsi_idx, ret);
+		put_device(&dsi_bridge->dsi_host_dev);
+		goto err_unwind_dma;
+	}
+
+	ret = mipi_dsi_host_register(&dsi_bridge->dsi_host);
+	if (ret) {
+		dev_err(dev,
+			"DSI%u: failed to register MIPI DSI host: %d\n",
+			dsi_idx, ret);
+		device_del(&dsi_bridge->dsi_host_dev);
+		put_device(&dsi_bridge->dsi_host_dev);
+		goto err_unwind_dma;
+	}
+
+	dsi_bridge->bridge.of_node = of_node_get(np);
+	dsi_bridge->bridge.type    = DRM_MODE_CONNECTOR_DSI;
+
+	drm_bridge_add(&dsi_bridge->bridge);
+
+	return &dsi_bridge->bridge;
+
+err_unwind_dma:
+	if (dsi_bridge->dcs_rx_buf) {
+		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_RX_BUF_SIZE),
+				  dsi_bridge->dcs_rx_buf,
+				  dsi_bridge->dcs_rx_iova);
+	}
+	if (dsi_bridge->dcs_tx_buf) {
+		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_TX_BUF_SIZE),
+				  dsi_bridge->dcs_tx_buf,
+				  dsi_bridge->dcs_tx_iova);
+	}
+	mutex_destroy(&dsi_bridge->session_lock);
+	mutex_destroy(&dsi_bridge->dsi_lock);
+	mutex_destroy(&dsi_bridge->dcs_lock);
+	return ERR_PTR(ret);
+}
+
+static void __dcp_dsi_bridge_unmap_buffers(struct dcp_dsi_bridge *dsi_bridge)
+{
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+
+	if (!dsi_bridge->dcs_mapped)
+		return;
+
+	dcp_dsi_dual_unmap_buf(kms, dsi_bridge->dcs_tx_iova,
+			       DCP_DSI_DCS_TX_BUF_SIZE);
+	dcp_dsi_dual_unmap_buf(kms, dsi_bridge->dcs_rx_iova,
+			       DCP_DSI_DCS_RX_BUF_SIZE);
+	dsi_bridge->dcs_mapped = false;
+}
+
+int dcp_dsi_bridge_map_buffers(struct dcp_dsi_bridge *dsi_bridge)
+{
+	struct dcp_dpu_kms *kms = dsi_bridge->kms;
+	struct device *dma_dev = kms->hfi->dma_dev;
+	int ret;
+
+	mutex_lock(&dsi_bridge->dcs_lock);
+	if (dsi_bridge->dcs_mapped) {
+		ret = 0;
+		goto out_unlock;
+	}
+
+	ret = dcp_dsi_dual_map_buf(kms, dma_dev, dsi_bridge->dcs_tx_buf,
+				   dsi_bridge->dcs_tx_iova,
+				   DCP_DSI_DCS_TX_BUF_SIZE,
+				   IOMMU_READ | IOMMU_CACHE);
+	if (ret)
+		goto out_unlock;
+
+	ret = dcp_dsi_dual_map_buf(kms, dma_dev, dsi_bridge->dcs_rx_buf,
+				   dsi_bridge->dcs_rx_iova,
+				   DCP_DSI_DCS_RX_BUF_SIZE,
+				   IOMMU_WRITE | IOMMU_CACHE);
+	if (ret) {
+		dcp_dsi_dual_unmap_buf(kms, dsi_bridge->dcs_tx_iova,
+				       DCP_DSI_DCS_TX_BUF_SIZE);
+		goto out_unlock;
+	}
+
+	dsi_bridge->dcs_mapped = true;
+	drm_dbg_driver(kms->dev,
+		       "INTF%u: mapped DCS buffers tx=%pad rx=%pad in display domain\n",
+		       dsi_bridge->intf_idx, &dsi_bridge->dcs_tx_iova,
+		       &dsi_bridge->dcs_rx_iova);
+
+out_unlock:
+	mutex_unlock(&dsi_bridge->dcs_lock);
+	return ret;
+}
+
+void dcp_dsi_bridge_unmap_buffers(struct dcp_dsi_bridge *dsi_bridge)
+{
+	mutex_lock(&dsi_bridge->dcs_lock);
+	__dcp_dsi_bridge_unmap_buffers(dsi_bridge);
+	mutex_unlock(&dsi_bridge->dcs_lock);
+}
+
+void dcp_dsi_bridge_cleanup(struct dcp_dsi_bridge *dsi_bridge)
+{
+	struct device *dma_dev = dsi_bridge->kms->hfi->dma_dev;
+
+	drm_bridge_remove(&dsi_bridge->bridge);
+	mipi_dsi_host_unregister(&dsi_bridge->dsi_host);
+	device_del(&dsi_bridge->dsi_host_dev);
+	put_device(&dsi_bridge->dsi_host_dev);
+
+	of_node_put(dsi_bridge->bridge.of_node);
+	dsi_bridge->bridge.of_node = NULL;
+	of_node_put(dsi_bridge->dcp_np);
+	dsi_bridge->dcp_np = NULL;
+
+	/* Drain any in-flight transfer before unmapping or freeing its buffers. */
+	mutex_lock(&dsi_bridge->session_lock);
+	mutex_lock(&dsi_bridge->dcs_lock);
+	__dcp_dsi_bridge_unmap_buffers(dsi_bridge);
+	if (dsi_bridge->dcs_tx_buf) {
+		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_TX_BUF_SIZE),
+				  dsi_bridge->dcs_tx_buf, dsi_bridge->dcs_tx_iova);
+		dsi_bridge->dcs_tx_buf = NULL;
+		dsi_bridge->dcs_tx_iova = 0;
+	}
+	if (dsi_bridge->dcs_rx_buf) {
+		dma_free_coherent(dma_dev, PAGE_ALIGN(DCP_DSI_DCS_RX_BUF_SIZE),
+				  dsi_bridge->dcs_rx_buf, dsi_bridge->dcs_rx_iova);
+		dsi_bridge->dcs_rx_buf = NULL;
+		dsi_bridge->dcs_rx_iova = 0;
+	}
+	mutex_unlock(&dsi_bridge->dcs_lock);
+	mutex_unlock(&dsi_bridge->session_lock);
+
+	mutex_destroy(&dsi_bridge->session_lock);
+	mutex_destroy(&dsi_bridge->dsi_lock);
+	mutex_destroy(&dsi_bridge->dcs_lock);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h
new file mode 100644
index 000000000000..07f7fdfd9ac2
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h
@@ -0,0 +1,75 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP DSI bridge state and HFI configuration.
+ * DCP firmware owns the DSI PHY and controller; the bridge submits HFI commands.
+ */
+
+#ifndef __DCP_DSI_BRIDGE_H__
+#define __DCP_DSI_BRIDGE_H__
+
+#include <linux/dma-mapping.h>
+#include <linux/ktime.h>
+
+#include <drm/drm_bridge.h>
+#include <drm/drm_encoder.h>
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+
+#include "dcp_dsi_config.h"
+
+struct dcp_dpu_kms;
+struct device_node;
+
+struct dcp_dsi_bridge {
+	struct drm_bridge    bridge;
+	struct device        dsi_host_dev;
+	struct mipi_dsi_host  dsi_host;
+	struct mipi_dsi_device *dsi_device;
+	struct drm_bridge *downstream_bridge;
+	/* True when downstream_bridge was acquired from the DSI graph. */
+	bool downstream_bridge_ref;
+
+	struct dcp_dpu_kms  *kms;
+	struct device_node  *dcp_np;
+	u32                  intf_idx;
+	u32                  dsi_idx;
+	u32                  fw_display_id;
+	u32                  session_id;
+	bool                 session_open;
+	/* Protects session state and serializes DCS with session HFI. */
+	struct mutex         session_lock;
+	/* Protects dsi_device and its shared DSC configuration. */
+	struct mutex         dsi_lock;
+
+	struct dcp_dsi_hfi_config hfi_config;
+	/* Serializes DCS transfers. */
+	struct mutex dcs_lock;
+
+	void       *dcs_tx_buf;
+	dma_addr_t  dcs_tx_iova;
+	void       *dcs_rx_buf;
+	dma_addr_t  dcs_rx_iova;
+	bool         dcs_mapped;
+};
+
+#define to_dcp_dsi_host(h) \
+	container_of(h, struct dcp_dsi_bridge, dsi_host)
+
+#define to_dcp_dsi_bridge(b) \
+	container_of(b, struct dcp_dsi_bridge, bridge)
+
+struct drm_bridge *dcp_dsi_bridge_init(struct dcp_dpu_kms *kms,
+				       struct device_node *np,
+				       struct device_node *dcp_np,
+				       u32 intf_idx,
+				       u32 dsi_idx,
+				       u32 fw_display_id);
+int dcp_dsi_bridge_map_buffers(struct dcp_dsi_bridge *dsi_bridge);
+void dcp_dsi_bridge_unmap_buffers(struct dcp_dsi_bridge *dsi_bridge);
+int dcp_dsi_bridge_prepare_session(struct dcp_dsi_bridge *dsi_bridge,
+				   const struct drm_display_mode *mode);
+void dcp_dsi_bridge_cleanup(struct dcp_dsi_bridge *dsi_bridge);
+
+#endif /* __DCP_DSI_BRIDGE_H__ */

-- 
2.43.0

