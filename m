Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092095;
	b=18edhAkgs7SdjKSiwLjHpMpcwhAPd5nz4q3KuRPij+bYyD8cQEhRPZe4krtb/hjNgYkK
	 s3ThtxHtD+yMO3qR+dj9HkQEQFq/SNuDi+2wE81hG74xKPI5jvQH7WyvrCBq0G7hBvG9b
	 zrqX+XVZ+W0P3NYxRHWN24FiC1bbedCxDHQFzGNxDK2Xx0E741f/paK+aNrCV98RgLjNh
	 l8rRMfS/6rYblE6V7zZYDYXW9TP9nGa+zGKHbwzOk1XhoCUfGkPecIOkcDpWCmfc3RCuO
	 hs6TLbVOFHvwsHmA6YJFFnQvFqAgDvv5RtA+IKXwzA4L3b/i/P7VCsBZYFmHB5B5LbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=QS9ZJ13vQTbtMqiVCMqPoyBeBuddacUz8b6rfijpDuvaevkwR/pfygCn5yyORAUPRSwU
	 LnFV/yq7Sf22sJwuE9mctI1tlekO/FuxO+JkLSn8pjGr3DznH2ic4W+m/2LRhcLWhDMQz
	 zjJmJ23QlcxNkSejGhQQy4WOFsM+xpFdOsoZ2Omt8o3JRfkPag6XB6dR7+fEHxaCuQGTC
	 8IgcMROq3CSVhA1xadP1Kh5hR9FRzYXAdMb8cGnvZr2GUCUoUfHl8pPJpSRKryKSs9Avh
	 rnFnS1zGnsTk5Yh0j5R7ewwGcje8pWcHQKXkKshXtpHipPND0W1u7cvtS1dR+FtVrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cC07QL/o";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CE1606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cC07QL/o
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STTb804769
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=WpG7H90Y8YfUAG2C
	ctWjj9kR9xknMchYsIQJDj2+E6FhrJr3etyPuw6GZSgNBq578HUWU1fpTjzprMBx
	hEaXylhf9GLdKmuRg7x6r5Vh9fiHSanmxbI6NTGwAW4Yk21lnRp9R3KFLJRFx2ak
	VrQIZfHaSCTTr1pJG8attAZ7OdBfp3zeIjdWCRGu9CDnWeGPBJWrTBRdP6dH/b/V
	mCiEDNrZP1D/+9B3wnhKd0WVjxeQOxujIDjR+imKGEE20sN48MyuDVxEnLNY/So3
	4ZT7YKwUWJVqOwR05QR6JeBPXNASpRXAS0jU6HDRotgCzY86v/79FwIvmiGi3r5Q
	klfQlA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbr88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso2405410b3a.0
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092092; x=1798696892; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=cC07QL/oe9mUkkc/ckoVsy40Wi/y9Nzseq9Xan7U70CovWOWgWwjuoO0+j4HI1iAsq
         wBTaHdXyl7fOnpOngtjh4kerAcniBIrZvvZ4URjtFM4FJo/fGCbYGdnZPvC0tHIHPN3X
         ngfBPB4U62c8WQnVzk4HL6PDbVbNCuZPVbC1TGuCl/w74Q7dK/eV82FHyoNLisS3Qg59
         kLH4ti+00dvNznpVUwfXY9GTk/5Ry69J7JAf984/tkDwBSz94HSLUPvctiM6vfj0Jrjc
         Qrm3Ec4LXuKnSa3t+PUJLFZcGc90RtKXxoljX9lzCfjfeHJgbUydHMUmk7weiz4DLa6H
         wGxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092092; x=1798696892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=RoueLzg0KKMurn7PIRRNvwia+1CepRrC3ON9EWNNGrhi2yIzWaxcNepKckfIaGLxh9
         5ric3/zBn9c1trjGiivwqrfPiVIadEA06YpkUQ7RcrDrRBgTY9ta2dlezJOrUYiSIP58
         o66JNJAUdTfe911nI/W7yo6pf2C5FhtjPgscFRVGO5FNhjnlZbnaEftFODjeTcIIbjQy
         q0dxbn5O7lR/uLluPi/unwivHXQqXG07X9YfPuFMQbuKTUnjHuXKzq44dyoLovcXKrwv
         inq9COfM3ufpylOM0SGSCDOIAobcvs+OV9fSoUkWY4kpkq3V6P4x5SSz94jekQOJyZ8T
         UEgw==
X-Forwarded-Encrypted: i=1; AL+hErHkJOzhnjzyPsw2XuUwvlyspIg6bMxdTnpgSHsRJGrl3d/FC30ov5Ti05ejvZHu2IB+S7KsLUoUu6XZJJzHWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdJl7hSBbApzuqop3STi+GVs6TIm+14eNis2p2CvK8L54qbllf
	jQ/NtNBFEgzgcgg9S1SZJ9Eqi1Xv1viSp5ioJpZzPCy4VTr/ermu7CfwHVdxQ3m/MpN61lTRavp
	huOuBAmhZp12BiNiTmmnAXcTHSNPveedae4DAXWdOK2VeNESFM9VLJimeBGavblFZxRSXEA==
X-Gm-Gg: AZFdTZcJICD18tk8jvNlXLNM49dvuSTHTxop6WlI6cW43JoO15l/xOfSsHrPbVgqYcU
	PniFnxEuluacBcGtuC1JuAEvuc6aEDdSEI6aO6LU0ql2JN9hQScvhZoLq70BRdhKlsAXfICbELt
	PQKA6EjN1N5OcZ9dZZr6FFkV8HZipL3Gr4rc+rlb6FHRlFvwC543u3B5NgIX7M7cQeRlPrVDMpN
	dpNAFn8O+ryQTE4FLPaOPBWOIZzdMnJqWeI+7Rnb5sd1luAEr4Bvlv5bMr28z/xwnPWMe+26iXk
	U6Ia2Lbt2wkExLPnjiPjag0BrlV10TEPy+aKMn38lhw4odfL+V2e7eAHCc62+HPgP/8exiO2zMa
	80nrEloQO6UCkl5Ki8I9nSj2mqbUh2wHQE++M8D+Kwz51cZOnyu6PC3d6dpdlBTq/CuWSuvMj39
	e+MhCiQ3B7WgDRTldaWuM=
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7415015b3a.35.1798092091919;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7414980b3a.35.1798092091382;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:23 +0530
Subject: [PATCH v4 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-23-cc623f1deaa0@oss.qualcomm.com>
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
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=wbey5voIBOq28+scqWCpI6KI4y/6ihaGkxvxGvAqAtdtp84NOBJu6uoyJobQUHK/sl2Th4XcS
 7LuIOOMPn/BBfDY1trvcVfiawoSsf8wWYN4rMA3uKKpj8aFMZZ8AyH2
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX853htwiHpTvu
 kGor582M2OIWDQVjmRKpCq1FonVYcw0M+4/NRwybDrP8NTelXvChxwRqLaMG/3Q71TwxUf5Vl/r
 0KFFOm6rntyYZ+kLezoDd2Tl3kdn7kY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXy/GyVhM2L5/y
 1kPYrllvqq/ERwTmhOxz+7lD6IuKpAGTa3lohDtCSGS+y9RDGf8xtIBSNNK/b/AR+go7SBYv+Bl
 vmq4UQnKCz7A/jnJyxUsX1gT194zYJJsOZNqr0q0r4+00Wj++RrRRoRmfH32sJXQi8oZXiZgCHm
 qkZthPwU8DDKRyEzAJSXJx7dRMMGYwQ+wvMf3Hp6v0olWkZk66wB19Bb/wZwRfG1dGfq3sWVxmq
 PqZyM1aWj4YHsrWoKBkY77yBjFNyRmP/LQidK02hEggHM9USfVDwCbIQMgop2N+W5/ZjFcmgKAr
 JfytDaVvZoB5N8va3jLnOJEpBigN4qAbgaKOPfGCK42M7jWRa6IbrxX0k2z4VreAPdpuu2KT7T/
 xOTM8rWiMY5ZD9uDlCBDaErRuy3NQHt0JljytMCExyQERl9MpVFJMRCLGrRFFpiNSR1rnXeENk4
 2YUcT/FRD92cU0OUvgw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb53c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: oPGgfJXv9HCDJFw9JgT5523ocrZKn9nE
X-Proofpoint-GUID: oPGgfJXv9HCDJFw9JgT5523ocrZKn9nE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

