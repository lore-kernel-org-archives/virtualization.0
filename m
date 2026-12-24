Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092050;
	b=OFOXfRyyJ5rutk4ipykTzhTgvGQ+iBM1Q2DpwbFlkEtl2LKMIn17yx9DkCObJQLQvpJg
	 v3xFtE4vAiUchp8Hs4X1lV5j+2g2WicsfgG4BGptk2BYUc5Dvbdu/5RO2P74PYt/fqj+Q
	 1K9av1sJj+yLZVUbIlfqjwYwL4YdH4qtLbYFnlr1v2z45pbXLFJBScFJEMt2OwBPYAzt7
	 9+0+aKwXtUwtS2PgqHSARgG85QDby76jodK18QjIROOTWrSPF2mO5U/8rVW1LO3nzEkfa
	 Ezpv7hnx1J8aUNAqIJJDoN9DUQBaLXzzjFln2LbpibjOP6pkngqo0mu4BTYoTNZ8YzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=XKsEvyjAamAtxVRxV8HEf8sWYosiYiq6FvXqbt/xZsMLbtNOezEo351+l/6BWo3YYqC8
	 XXM+sY9J/B7ra4FrZhc/UgZ/F08v2ohK5ZaCH3kwd/wkTpLKEUdR7XddyxGJTDk9MV+7D
	 CCdnVPUdcyzQjxF5qjRsTL+pgCSte/0lu6gK1PLPGuOjSHc8hqpB6i5d8865XXJzzDJ+3
	 Dev4Ttf1d0HAgC73/iNeP2f87JVbp/UEWaZdp28vWsEFuhAPdkvOMGeKAFBlakFL9uUcw
	 r/yjM7JIBfDfbVA0nnfIIgWWpDz6WUR0Lbba6+REeqjETDnRC/oTRxz+al+OpsKdB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WB/8WdXd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GN+0jbqO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7863A606A68B
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7863A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GN+0jbqO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSLR804766
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
	fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
	NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
	SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
	xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
	/RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
	NXhe+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbr3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:00:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so24632955ad.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092049; x=1798696849; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=GN+0jbqOpLZC0ltgIYcdZF3WIZRLghv2qkoxC4NM29DJjxqQvsKYuydUD1uSkWhSg6
         GWZUVmZUFSqG87539wtzCK04PPOshXuzyLrh3OBmnC56BDICLHsQleroQZ2+nzsKhWB4
         pdqy25i+Mf+4y7PyfHKnlzw+32pUf4DxOU8aAZTSYiiO2X8QOo9eDIMfa6ov1OhOQiLk
         cI6rltQzRjQT4RTxvSTpQbAZBjYGPolKITbPULO26ji98HZJefYETVTL3+OnMri2fi48
         +bHYDxZBHv5qPD8h9eZGdi/lc/0iQYSv2XfEhKGWucVjRBdqsWUR2AXNS8zor9AXv0Qk
         90vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092049; x=1798696849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=tmYAeTXJE/J6d5fwo7exeuEspJH4v2nwM+c4uBP0KyQW9AoCgvIrbVGq3H+H4Aa9mE
         33osz8CBc28TbJq8Aa9Ku4F7Pt1zFM2WEZR4nZIY5kOpn8xhgR0gj6FeG9j2nSTf9fYw
         v7JZ3Wrx1uGJJDMkKYIN0GIKuU7DXwxspCIlaGITFIG9j/jGRYqCxsCfoFXG9FXu+aRX
         X+VwGek9cz7k2wwp9gqlMsfHrxOSmYW4qDobAqCJ8dg7jWIa5FSfN/pGXe0RlOt7sqq/
         Om5nJSBE9aMoTKUTh55d7fw2++L5T4tjba92/0PCBiZJm8goioqOhQMIIda7dORw/QR+
         Zd7A==
X-Forwarded-Encrypted: i=1; AL+hErGsbHEU8fsc9R5W/PadnxWptFET3OtOnC9J9kmLjA/BZio17GgmUCbo1IbMu+fhx4nKaM1Sx8hTkv8qIFx48w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFihZcIVagJmeGEmYAEOTXKVaf6W6msHCz7ARiMqXgvwlZak1P5
	DW3jYKFZGOqw+IEJRFrYjV22es0vmGvZX1QriZ+0gt/AR2OenfLDJAbeTP+HV7fC+oeZFCaTetP
	Dbo8nlOX4ZG/atTeZkQvWU3EDencEetbB4IlCQ+RuonS/H+RNJnR4XAgtIjikrdm4C6b7xg==
X-Gm-Gg: AZFdTZdDBrUqL+WBVPYL6zVClhxwLhD8hrJbeAseX4dWv9yHZNqOWWknEv/CCMnoCV5
	fCNnKHAZCkqcGY9UmfdrRJQBtXjFnz7U9RUQkzrDIxcfL7LHMun9aUM8WjcLZ5XD58sL8HPieGV
	S2LxyozsAbzSBEjHGl4KbdbbOux9iEkk6GBy4bjDaphW/Xg+M6BHxZXgHk+gtCW9sF9r22UvukX
	Oaj3t+yNyinYa6NHiheunZGIZU7PczxzhSuNhCBbxzBwk/XV/cKuvkzbPu192shbYxI4Me0gsDp
	EarZP8BsHxfIgsKW/TZfIM6Vsc6nq/KsZEVbfoskgcmGDUeEVHxHMcDw9tqKbkYzjTLvSmjZoLe
	Kpcg0aUjIRxUyU4pGJqxmjeoHbxEK0mJybkMHq+OAKUbYdUf5bym1he7jvFfmRi8Bbx8OoOUb3v
	SsZOQFtSleQwh1/cr03sI=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680355a91.53.1798092048204;
        Wed, 23 Dec 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685;
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4fTdeDqjeAzQ
 7fadS66nx61n2qiLZxiCWk/9toOtJ7ibbr87sr9/PQo9Zvz0F6WEN+soTIPRUfUgQLZQ+XBhEd3
 Xvr/2cJihoExIXH55aDy489gMFm5mjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXyus0H+hyr7ph
 L+u0Mqe1kt5q2Y+Vdmvht0wObiPABQG8rV7bmOkXfRhrbmeKJHt/UK1rU4ENI+FMC3XsSVT9VmG
 6fINgoPsrklnohHaa9GR75PtLFQZciim4rDQK3FMXeCLeyfq0WBibhBFCk9RDmamsMpYlWZnjvG
 5RSFbmseYIQ8o2NqPKE7dtL+y60oOKnuoqit/LnZqcYfeSZqKIgdr4alcG2JIPuqmj38DteMKeV
 UaShXQSdLAyHrS74KQUr5UjgyJ0jLGNu4xjXFttOmwMDzJkgWjl7VMVNS+O0H0GSGmI/7mMWWWX
 VkGu8GH3/fme+oVi1uaUmj2aF9RRmvMMGVmSIfq2r8ooECiTmE4NyHOuCX4qMb8Q2D8RMjGJNxj
 745GpG1O5yuipzcgvFHFTDxUCy2kmcjLbGrDO79lttaojB5J1FhG08COqiLj4U0MdryoHZEHmKD
 yvWr86Au20EOl5o3mJw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb511 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: LZHK5gY14XavceOoKvHTIum_ZsNw7RZd
X-Proofpoint-GUID: LZHK5gY14XavceOoKvHTIum_ZsNw7RZd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

