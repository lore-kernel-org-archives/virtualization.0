Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092061;
	b=Rp3oAG+g7sXU9bOwjfg7q9enePW1aq3hHXijSY1ul77clyIqM+L6aOGXCo5rN3uzGdA8
	 ijpawswnrSYtTqn19wGk4YerJxl652atjArhdUS61r3dUs2OeCL4luIbX0GX+SXGaLRDH
	 hsf7evbs32eiOcaDwhzS9iPC+3rKRko9N+718dcl+nXiuvz7kAJ+JPHZeNTWKMZWelJKA
	 k2Ncod8BNskcFEwNJfu88ZPbqUjIDPU73jbW4RZeP7xQVAWzmHUeHN2XEo/ZZvSX4BERr
	 8s6bw6BeBHHUW8+vC7IYYAZjG7NmZhbHiOU2VbyR6EdZOkdH7vgNQooyJdqoddUBDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
	b=oIW/+xuDPTvuOmnD1K+kYfpf8ikhI2t+e82cWmiqiMR/lt4rzg3ihVhsoZBUIEAfiU/t
	 bX4EiXG9t3HE/I42FpyqermV4UCOD9OjGmbt+9s6vTQd50RJiEP6oRaiBWKf2DNVBiahX
	 dKtMP1+Oi/rX4xWY49GROmC17sqZsW8ptJhUDdOYRQysQ4/+a55OhkZGIsvnR50I/Fmys
	 8GjpsAuL9of/u51xmZcn9mfCHJuAEBxeSD+JaDjknFxkui2lxDLqFleb9A+gzbe0PwJAi
	 VHdAlLiKL71uyz4ivz0zgix4Avdn5ucoctKATSp3qrrDU2fpHVrbtthRE4xQe/++A1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKfEva1z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924E1606A336
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924E1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKfEva1z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SL573367152
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=; b=YMn8yPIPzRlB2p8I
	+33ZsnjPldUuWmse6XeWW5QveNTyKVREnAF3RHCrS3fYiMnE2HkRXRfjNlT8Ql0e
	okkFLkRdxmx5cnXEMIFZVXVJ3+fqMPxOaiZizphRaEI49XcqK+tCFRXvPkvepX8p
	gvesiUWh1/u9j3DGTYvBx68fsUa1Cv47XBcndpeVPezapjUdsr5+FBkviI94WKCy
	EKkpNyw1U/bXNz3cdIN9ddkp3KH+wBV1medqXuzLVa/r5DnOl/p+mLt/7NfmRpkC
	H4uEea9W7q4JHkYqBVP5MB2anYIEzplhtxymtlJkNNcfAS4oWenpMGw1Wt6AlRWK
	BLYzGA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0u61p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:00:59 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1632215a12.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092059; x=1798696859; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=EKfEva1zp41E1YflpG7plwYcG3aLSHBqEeOr5/guEdKw5XGt3RLUm30PUfQHANPhhN
         2ELfBCRqeOYMU1unrFwzgjj1E89TsOs0DryD9B8vFxafFuGty8hVjkDW67Ha7rFWg+5X
         cJ1T3bcGI+h1VDCVIvKtmo+uiar0ZhR6kyUzEYfNOuw5atq+5TbcYOACkNUPpmr8NoGY
         0jh8eUsJ98RpQ86RMbeqLBiLpZSZgWnCoHe43K80LvEkFOZP3rGoKWhRd9s8Vim3AKYg
         CfTjXuEUfuqdcnWVX6os3/edjooNDK0szCal2xOJbQR0epliA6bko4QCw/Saxw2j4wqY
         to5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092059; x=1798696859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=D16ZIZvel+EKTUgatFuw957fqsAXwlM+hN5OlVLogLrlTtevCckKRuCboTWWhl/jr1
         am22Qpvu+zfO7J98arpJsTKQoYYq6xlYgiDcschK7AOrnDVAxveALh+E+dZO5wSX05E5
         hkqchiE3Pb9M2n4aWazD2Dm+s+IwdEOo4CZJXH2bHbJYj2ddeSjpduUSRgvg71WsgPgf
         l5Zkx+v7q5I6zhv9dpYtmYTIBdsip6Y0jq6NAcVP2yF4JAGYcITfWQadJI9eMWmBumsf
         hniwNyEXB2cBwzaaZwIzrlznMoAmTLV55ZC59d2EOqMzggF6n/m5PAe3C5ctOagckqjM
         ty1A==
X-Forwarded-Encrypted: i=1; AL+hErEQKif24zHifru1pDv9YKRWgpVeU3AAasqNc+hCnuXVup+L3M3gfBwSAqS9ZuYp51EApV3FOMdFl4b4MeaPGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHoM+qiRBtCTDoTuuia6NOQEHxu2bbcnKY5njwMirsAYrevUDm0
	JH78LIbspQaczR9p5IaAvPZcD3FTzIVnR87x5/vieWr2ktzUnod1jd+dtqZzQ3TctwIsNjk4ugp
	Ic2yAHTl2uwGZQIEgopOLCq74WPNzx5j7ItKTuOSUWa0qD6MeqmGDtucAdeVgtg9jav7JBg==
X-Gm-Gg: AZFdTZfcJBbb/GZIgllAGPJl5KU+kSn6lIHprOK+vkuQQQBEz3OQWlNL0dbII/pfxac
	Sgwvvu4pvyh4kF1OdzIef99YneZT45FjJXQYGNikvFOdCA5ZksQT1h+mSSA8ZCqgWmPSeYQQIdc
	HYvAg44g8SUYdEJ764INQzvXaANLdH+YL/dx9S3t4ZbtJcuo5En/kfuKrg60rnFam3dSXXz18VY
	0oKeRi1+UxXkOlrbVkSyT0FTfF9ElCf6mknKxi/jm/5pw/V/vBHuR4CA1VpfKBLfryCMdBsYYbO
	drQga4xWVXI70Og2gJQtJeH0Ip1Q3EyEbgGdezSHgvUWnJXmYUzuSSl6br0T0yUf0Pbr0u8Fo8G
	DPrivK435cJEbINHwqXA4zH3qTbYz7Ac8de0v7QYEDsNOxF7JHoXb/q/KSiVfriZEtykNVtAdpz
	E6ydi3TzAGUMFMxi7kqBo=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420385b3a.25.1798092058962;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420354b3a.25.1798092058481;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:20 +0530
Subject: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2481;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O/YTaGoGjnqGOKlJ+lEQG/zwaz5pbJ9DN2TVE3Cy1YQ=;
 b=5V4o/N22Q8wQd3sImoi7GD+HFieMUDk81wdEoQp+3Tec41Bfhrluh7lU1LgKWl2s4clAH7F5W
 cmPFi0llEx7Cb8nTvJneGZyNiOibpwpit9CynN7Qo29RIHf1uRapbHc
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/KzP5AUwMuAZ
 4voq97Bj0opq3wl4gz4H85gQ6GArh6zHX6D5q/pb0Mgyc98QuN6JTcgQ1t59ytcHvAasRl6ZHuQ
 yifyXdmfat4eF2xVxfGEPM/AnTbeWlj21Ml8pSBN1gmVa7bTZXyp9geSSCno8YeaQIh+5RAxZkj
 ECS3fCLNYr1c/4QcgO4iNrJ1I6+e/z1cOS2LbLzvpgIZX+N1KVqa7w9Id7MKxEiCcrRFHwKQJwX
 EgRoTlFgWeOSUyoAsblzEvC1r+PZtmHroKlbCFDIxcmTdmkurQnGqSQFLNLXDA7eJAEqBxdxJ7z
 3gZBi1sfU6jrMGsNZGa6N93XP4ToVm8/oFmIyxUkjEl+6Hq+HYYuUpd0XkSM6rw4uLv/BvVSoSg
 nIjI6HPp0ZsLmda9qAqWr8ZMfRiA3tklFAWVk1kzytT6vUL8pXF/FmGNPrqWuLae4q+gmVTuiyO
 HpBgdapvl2CmnE86VsQ==
X-Proofpoint-ORIG-GUID: T2nZ_0C5nyuTrQgoue8ppJmYMW6r9Qsj
X-Proofpoint-GUID: T2nZ_0C5nyuTrQgoue8ppJmYMW6r9Qsj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2Z0pqJG5N/xH
 TZkGZMBf7tMxiTweMe6X+edV0ZH7qGVnR0tt/Oj3+AhL62MHdsiLyTDepg18SaQqA/+EzWf4bkB
 Ze8ztERfNyuD7HDEniGNhvG+ez6Efmo=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2cb51b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=CoXjSYQBkbJwkPef8mcA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

MSM now retrieves DRM private data from a devres entry identified by
msm_drm_priv_release. Factor the allocation and registration into
msm_drm_alloc_priv so it can be reused by both msm_drv_probe and DCP
before component registration.

This ensures DRM private data survives component unbind/rebind cycles,
fixing the case where msm_drm_get_priv returns NULL after component
matching completes.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

