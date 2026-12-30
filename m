Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611338;
	b=NPHcYgLAjyUcXjRJ2xTdsWKqy3EQfz38R1wihHrL0VS+5TBxXEx0cOszyADj7Pzu2BNS
	 d/nAKBESiW4XXl3ak1FKNN0h2/E+kIV7y3+y7vYW7HnjUiD81p7I9W1tR3FYf/Flx21Z3
	 lmNuhBzTO9HcRp9wd1UOpEoKOmYtFmuUrGqYH6Ba/1LXC0koqD9erj5FGn8c/oCxVtX+H
	 u4E0QSwvixEfKGEVEZsRd4YssoLRmMS2Uq0Gzwv1cG7Hx+LKk3lFpVXgsJcqAfGaHZ0FS
	 Q4fOIWTTPMnpNHZ4vY2XEH/ekT57Dy5NklDP/2ZJp2BHmw+2p8PSxTs+HKuoBojwI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=Q60/ESkCeF9eGbC0wTMHZ7hIb6kt29HaWOO9txKXJrIuGKm/WA1e5u2a33onEwM8pd8x
	 AeyT/B3pwdBXwXKg/9aBSsMs4lOSdXx+bm8oTYFYRsvJh23c+FK6WtYLRt8O4jF2a4ekP
	 bCfJwlLz2GYveWVpivVAF2QRfEusVFYMjYJjBB8ZPP2k89vxBnJaksYp34dVQgJrQ1kqu
	 +l1FXdch21DVaY5YduAROt+saSFaOJDdp5P5/R/xQ5n1loAqEF1gkuwjplWpRWpEL+nlF
	 FvVWt2ljQF+wa2EqY6WWq0ne4nd+ebuLdpENXbBsW5i5LVPdfRCDm06Ym6JJ8EJXH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlYrjzEu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2213F606A683
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2213F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlYrjzEu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbX5B3092533
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=LzndK2x+PtnzTX1+
	bCIlBEgtpWH8IYc/Nyb35scOyF/U5MtlOs/aJnVH8YS2Ns/alu1TZxXS9BfvoPdz
	OQ/ukS6wnRR79mnmBfAeMegvVTfLjM4jpGUXeg47pBoDaHs8RYgHQdfXKpVRnAEv
	dSye6ZD2HYNOYOaNF9W3SVlvxzAv7NnLUiJRCwWPwIouxSJjFI0+CAfNSerzeyiO
	/Y8jbbaOpjRhvbWySyRMGSiU6IXPbalLjvHOtdFAahVsmPHvkvyjSpzoHPr1ahl+
	SvzZS9XNFwNpKykNCJXpOXdeORHMt1IEQ6YPC2y/I2DMHaypC7Lt0uxcYsxkEc9W
	PV2P3A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh92s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso9192446a91.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611336; x=1799216136; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=BlYrjzEu8mT+ukMxj/AB/h7htv3z01dCn0p7miNN5ty8TOWkqMtTA+WtVEFb/y7HX2
         Yl/cctVIS4r25kxCFIKoVVcRoPxFs5aATy0OsqfJ2ZKkfC7RMUeerzrIxZMOBxIIOVb1
         ZsMHkF7CRPZf/QAsSSDhSWVz8X+U0SsDKzMaebwPAMQaYa4oTWTt4gGMD8DlU3gox34f
         +kipynQZd3Y4Y6y6K19GV7AsYfVH0gzkOmpD7YZ9v1TqFTEjglzy866F1lzj7srNeSfO
         XFmh8yV71gAQxxzO8eh8vAZu8yOstMXxqwjcxxfCFh+21tUEtipz3Fx18dJAWdWTzJq2
         n2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611336; x=1799216136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=TAuUzLAXbjsSboxyrBdK4/NgtIpAI87e8cJ/Sd07GPyFCOdgT42IKwVSYafkhB2n6/
         YGT11HqjcJoPHBXWh6oAm4k2iHH7K50V7+km6WTrCW/vLdWU11R6iMTFZscRmTsoY7pg
         ViGTuAQBeKrIg7n0pXnJv40R0Dt7p/bz3wTRb3Qi9xwimDUnMRsONYMzt6YCINePWCV+
         1FFj2ETel4EUnsn6xY5ndl59fcldZOz5G/yDlM8alYsqDVnCVCXcJE/rPQJQ9xg1P6pF
         vbC8D3E2iApl6D3arKuqwhYdxR1SWXbCPmCfXauBQMuoFeXYj/wMBtJYHboHeLX/XfC4
         roWA==
X-Forwarded-Encrypted: i=1; AL+hErENncvkxWr23Yol6sPzt6xFNpshw5TKeiZlcCPS+S60y4Ic+iaFwwXMKSBn/dAL5Axl8NV6d2yX6KgMdkyPTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEh8LssKvWzkEmcAkgY44P0uRGA6kAqeEBelitcoDbEG2ab6vfO
	aQq/k9i1RbJ/r+/nB8xK9ISoD89pr1KlLXsSbkPUTpVWUI4vSrVIc3OGZzr9g7UUbw83QVOBVdh
	MzdTAUwhM9UO7Ub06ycrPZ58L6fYw325NvYrV7BEWjklmRyN+yUrRE6ocoVuvSs5s1y+jDg==
X-Gm-Gg: AZFdTZeB3mQp5htvzONSmStceYBHPU7HqH+dHJk3U6jPDhVbbngw2bC0dbsgCe+n/7u
	vvd7nn1CvnRsMDJpzYuWDasvidV/TXs1hyXEuh/yN9e/zQYwy7yskzVqmi/OKnh5XDTgmhTc9Qo
	U+/l+LYoqeRxg+nMBMoRMvCB6EtZgCEsFThZj1qmAOy2p0wufqZIlmEaI8BAkPH6/1R54u6TSa8
	jl23Jw4Eo4v5avQ20iWythsGGrPtf7iqKG9la+PiT4jAniUfwA+qOfarNevxg3oacx3+fI3HYtr
	TGCnAvljYaRXJNstNj48EZWk5IF9QTp4Bqt0mLvMl0zKgisoOA8QEy0GvGVDQtoVXPen9594Fok
	cC/2TZwTjFzYXxYDpzhA3ye6M2sD2gH71JGKL9IyXRM3pM67pKdyKOmSxiIVQQWvXebPwVHaVy0
	1zkxcXU77c8kj4oYObqoE=
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17154027a91.59.1798611336107;
        Tue, 29 Dec 2026 22:15:36 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17153971a91.59.1798611335615;
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:49 +0530
Subject: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=EoTzhNjsP0XqxLJrUGWDFRawNgzBC6r/BkEMu356vjj+sWDy2xyJy2CN3ag+T40xe30rtZE5g
 hYGSYFpDbRKAccKicmIsJSONMBsOmHOFsh3r0Mb/YOCTIHamzDsVeXy
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: IQzhkWA4GoyCfWU7-iZMMoRK52FAsYSN
X-Proofpoint-ORIG-GUID: IQzhkWA4GoyCfWU7-iZMMoRK52FAsYSN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzJLTFOqM0NG8
 XJP+rsiUBKXgjUeO4IyBykIp0sc51DcoVx1+E0f5HfrSzGMOnlvBi2G4QsFTDCBd84dEgALIaa/
 2CVLgfu2lXSgZHXSYnrknzrL+WDnuZg=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a189 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+kWr1ITU8HFV
 UsU2BXV+b9gn0LCBUG+T5WrqhTJHE3EG9Y+XZkCgNVd4++O12hdGgFehDNAskXbrlaD3UvTmoDh
 yNEdWBZ+tEsCeA/XpfZ7O/1NAGze/SOizi9NralxM3Njem+BeA0tb45sfLjAbGFJtn5HRRe5Sv0
 lLijAtSw+pMAvOud5w2ajRo8pP9NsewWLpRwGnr5WwshBJhRSJNHeYEE1JXUcb6YiDVN3I2DpW/
 TZHpIPKIDyT/u9l8EQhMyciYHARobaDnHZSk61+WzL/dSFRsKAdXjhvRy/CWFgILvRD9IlPIvoM
 wq5aRJmyGM6AILypyOmBLxIxko/zH3rP6yChoZkea8RNwwYkZQrSXMeb1HORUHs0qOu9o2o9N52
 il082hV1v5l7hARQtFOojVRFMEuHFcxdSGNuSXO9C77YmpdoPzV8cRBEdHer51fYzjpTAfzUGrT
 Ho7h+Ulacs0mUuvGd2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

