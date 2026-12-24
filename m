Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092105;
	b=QNJLUrYzABF1DgLTn1XuM1BQwKl6zxa0q/ymwhlLKF50hiJsMTVn2I42CdUZ0luvQJQ3
	 VtWrce76IstVrHAQQFCMwmeTHONlf9DEMqav97gOcuUQCRqZXL9crbf4lSrYDtu+IZvep
	 u5OFOQYC+VzkZQSYMKreaqKcvIhrxqJqYTP3jN8UoB2uvo+uEpFh1NIzoPsX4berxTtdu
	 gQWD52jKy8VAlt7xl2YYn+XQa8Cr2y1Qhd/5j+8eL4NrUOeEy62LgIcvp0uVxWQU8SFKY
	 IkLGJpvmtkok2Bv3VKko+O2ieN7HaI0LYzVDmYSNYqwNTtJuxUxZct+hSdIDIAGuL7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=eBZ0gclDtME0ED11L1kJ10dniwrZ35xsRkR17mxxOAMLh4Bx9WhlrLbvsMdcRYygAZ2O
	 IJzUpvI44FZS3ISbJ5e2EqS84QtIv7mmbJEUrzHJPFEwiMK2EOFs7PQWwu8hh2vptqnXg
	 GEPJ8Sp+ytzDxQAEzG1wrHYe7ZQ6fm6zSJrefgmPI31CcWhDBAMSmnPKgo5R3x7IB8UiH
	 9CoPk6rlYDDshNjR8MF5vsepOFhHeWxUitoJicEeelSR2w0wN+VV9f9Aj8LgKNp2a55Z8
	 yl53OIVlxx+sB7rCvR4ALkrkp9ii4Hsw+td+LY2YITIihvIc68v+g/B6T7z558nZyew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I401QkfS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F7C606A338
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F7C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I401QkfS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SODT2278606
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=lIGEUG4ZeBaDbY48
	6ttZMWwJe4uOg455S4l1mRezaPXB+FgbiiSkRZU4KA3HEieaGqvuHpKgI8cznpGy
	psMDuerr8J0Thsfpd95nyaOm+IshYPywGizWn2maKzJso3d1bPLOF4r+iSpxVegr
	RN/lVFDKwY54qmt8cqqguECW96FqeVFhzHxg/lKnsZOwNuTHEL2x72x3bDJwzif2
	w3TUUk64OWVLLKaSqcl1SeIAx9vEidPKuRqoo3fAiXeNSA+QY7C4vwcmVoPhTuAA
	FunLPwsuXT+A0WokBeQ3U7syEelWHD7fqhv9OL0U3JXXi9KraPzaW61rg4wE+FtZ
	fvAssQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw717aw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2108648b3a.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092103; x=1798696903; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=I401QkfSYVrVAF9xIWrldYifnXcnP8Cx3HTFMKq67aHRSiG35mA/6lPgGF4ZkpGFmJ
         nuT4ejy/4JhOzJzFgnKxZ2fN33NzTaJhQQokwPMGnocEQGl/WUH1FWlqnDuUUDID1BD+
         C3NCDrc3SGOlauxRalcO0qF2TMeogk/txRNM8K2LOSMSddLGBWj4/oqE2eQN9Y0EIzVg
         iYieM8xzwGJIUr5gLR9xtCUDzi+7FFQwex2+V17mVJ4L6OhYHqqpT3RatCz5LkdIuLbR
         R/tkwlmsreGaWsAcNdnhrLRd2L1BWB/7Guzedr4FPumCP8L3dp5IOJgC5Ck5AJf4ffuQ
         umRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092103; x=1798696903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=QFnFmik2jp/fY+wg8uYCutuuJgJyuj9G4l2awtpIEjylNUxNRgmN+O1etCYyALHA8s
         kwedsQO9rAUKuISggo8qz6O//SarS5NbyOJ48G3fzndSWiho9YS+cKK93yyYlANU5cQE
         4/B/GFoAxX2/UuGztPz4fTo+NRjlqscJALqCVUizq6HNP2thM1kf/UTc6fmAOsxXnyAY
         PJcNUuPxhkmls00fIRt7SPDeyb1JPPlaT/ksIv3ULwo1Ku3EuNU6QdFuWgnFPo9oj4xL
         aGRwM873NE00k39F1itvnFj0rN9BcFM4PAtD9V/MRtuFiFRnui+Z5T5FDIl8DyjOd9WX
         3RAA==
X-Forwarded-Encrypted: i=1; AL+hErEoKcI/w6q7X4XyUo+mnPZ9sbhbgiaqoHJ9tOWPohPHQqVr1bEv9/bYxThmqKRzHCkpHEOkGWi+6avsEA3r0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFgzLHQM8/u1QrLpdOUJjFXBsWrNH4fpWZvoLvSed8fF9wzGp3Y
	8vwa9+3OwEjNZxvofUW5HxVbTWejoXr4rraFmIhyHf8UR9xoAcIVqYM3SeSPjQ/2bdgzObRIi5G
	WQU9vXGC30SHzhXqHPtA4+96ZuDrvSklWHlWLl7bXr/eE6CggDUCqeeweaie0AIKiwudCYw==
X-Gm-Gg: AZFdTZd9YIq+kjW+Q+eNONN8Vk4rHwUBd1V7hV1PWNU4Qxb1rjZSbC3F2Vz3ynzZwuh
	Wc40+3yzdfgucDr2tTdtScWor2+wj6j80gzx10/Nzy3bhXaY7X17x9zzQJjmAEBDnlXgEAYhHeH
	0z590GeQWGHGUio1W/SWmMJGBBEA6q6SgcF0A32wkI2F0+eaHF4W0yWY6IxNG0IvbNRec2KuTD2
	MISDyvCrAG9OkowpTIUzeFDUeEIBnRw0nqM0u86RkiF5Bnm8dWEluA1thMHphYBzCLs5CH8qGgZ
	wjkpm9Ff/gn3erxKMMhwuagwJ7z0G4zXdI32ibTJhE0m+rPCg6OskRFQnBhYVxHPhBhh3tzxdPh
	iZtSn5LI75JZGZ8w8wKDJWpYL3bLZoKRxUKzVcyGfjRbVFTDgjV89RdG18p3zM8wWX7ARLK1US5
	fI1UMqzf/tLrJFmFhGqWs=
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812517b3a.36.1798092102702;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id d2e1a72fcca58-8f274e02030mr6812479b3a.36.1798092102170;
        Wed, 23 Dec 2026 22:01:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:24 +0530
Subject: [PATCH v4 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=8WYplz2YV2QCbsG6xZKs5cOCHD24eEExUaFQhq//1nONkQN8oZuTpRiEJJp8teeI5WdutOiBr
 5zvzzCIqB2EAckpsghxiwJX/NT+ORN+zn0Q2cb1GeWh+JptrDP3lI4U
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: XAakHOox0Z23_WRCnlO3-dFHKjQTZjby
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/sfv7YxMsDw7
 5X4UtQp+pjq7rjzWhdqe2HPEzpDIXi38qPuCkVYDW41oZmdPLXW3lP2EahRUubpBhRtzamx+/Lx
 ed9WnYo2ZeSRbSVltyvU38bjC5oMrRtqkVQrq1OPZgkS4+b0g/qgLVohQiJ6g2j0gzjgSaPE9XU
 SamBdaWNvDH/ubVWnbJtLRRop6ina/4MBJ/N74SkNg86mIFcPnLGbb8wC6FxbdjoiBj0JllFPKi
 WHqDeE4uxWp/VJjmPjubzWiRCvJSTadtaqJMkgz7YOznwpW1bYT1wqFftxH9lvUoFdD8SEdRoBz
 VuzMHJx+MQ6g4eg9a6y4QHFkyTsQn9zMYU/XdAbJrrTUBWjs67H+GExxcAOSNnvFwMzgbdlfROI
 2k18B0Bfl3uQwOWsKTMwLgrPXiJCtmIl0EBaWFPWMxP/OVDCnPg56LZ3+yLVoKb4jpU12fZqNXv
 bQ+et1V7OTWSQx8FIxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXz6OqxnlCYlCZ
 hylZ7ULO8sNnrCSDkY2s2U5cK8v54vZeE8AGwEI5n5L0UcTA1jPq8ICQLVKWgT5iacHiEIM+XGQ
 v3Rs/MMBJ/fcKKRxYu83mrGbDONaqMk=
X-Proofpoint-ORIG-GUID: XAakHOox0Z23_WRCnlO3-dFHKjQTZjby
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb547 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

