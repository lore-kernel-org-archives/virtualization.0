Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611381;
	b=NW2gi5fAAuAbCdeVYsWr8tc0VytkispbE0+e1dsAMeDhGBZtgKRd+z7VIc89akbdqxFu
	 Zw6cVuwuhS2VtIUlfUaqJhIC5EBwtYuI8K69wRtqTDS7I+oGP04aDoxwfRc66FkNo+Vdt
	 slCnVcy8jExKou7AWW0wM1jkxnsODO/uUsYDz+FBtV7FFn1LPXfr33s9IVV3KHrt2b0OS
	 ewGVWP5U2D/e66MgT7nrMoBhY2nHrSUD7Lb5cXLK5aWFQVmXm0KV+/cUKeoYJhaozCbJ8
	 1t7e8Phk2Eijy+3uElNd0lHlAYAXZf/9nw6AKif5m2kFoDARXnrnnueEabBKzPKoutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=GiG33cFA+90gX8Aw/4aGWENjJiQpwMu7P6Vh3pSK1sqEXi780lKrMOJpAogMezfDrZDm
	 OWARkFrXdCuuL3UR1a7MP9nTbAtXsATvEfKXJYOR4FRIcrQqLIr1aZxi/hF6Z1ue2k0Jn
	 quMT4avBzAgsWof49Le5p1tB3tRnsVujo/th0BIF1UYATFy/eMKShTNnNIjXL/HZxr8sX
	 6gqmYYJbF07n3PoPpPpwRs8rrv+KRVjMRIzsHEdw8RtS3e/5gm1zWHCUim/bZrokAMoCg
	 8rLmt5ztB1eFVFZ/r8JCnCBrktLqo/UdxW4zmd2jnMJFzyGAWNwICcAd/mCiZN9eGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZt2e6eT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3BA606A682
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3BA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZt2e6eT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbANf2515807
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=QQOvLG26dSlEizhQ
	alz+FKGVFAFcB3Teg0eb1G3OrcrHaCkYbUhsXTCfjlp9GmDBdkPzXIvnB9LeOrei
	UrzEtezfTqK/Ee2hALHArNPTWNcEaQG+7Cw0kt6m9E9MfzT7zbsK9Q8Fbb7Ouj56
	H6AX5sPsBOnoEqXm8onADrp+vRyG243LOTP5kgRIl+M74daRd2C8E/iLku0RFPKO
	nEIDl7SuW240WM1LEx1QazIl0j/CbPDRIrG0LM7KO0AYSNhEVuU064eVkiTjLK46
	M9ddrPUhvOIjvqK+HVzf0P+aRd+5BRoXuN+AnZF+oDcNopcwhjMVeHmsbJ1v6y1T
	itEUUQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31krp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:20 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so4271403a12.2
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611380; x=1799216180; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=jZt2e6eTi8bWhMpGN3svkf38EhMuaGGMuuk0u5/ZHEzjDGNXwoqNPlncB0YiU8LSGU
         7sYUbW8d2sWdeZOzAEt5j9MFGYA4I0zLkEOZ1MDgeUnBNS2K/AtJ8sfpG7LgQE37ifwX
         1ys+AB5MSvJ1PWE0dBgEgw5OPkFcW5dXToP/wJnBYoOJbnYUSjYXoqp1xm7X+HFVOtEb
         QJQE3sDSvK2quW5SJOJRrSlQ6ou3cD4j2wUkkPrUqN7TeEpmvie6vchQHHmHY+icaCGU
         Fjgu6C3TW2myTydE017ZYZDMvGd+HaOd9dv1EsbVZ9FwYqqvr5y1bDLwailBGWPGUpj1
         uPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611380; x=1799216180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=t3dLXvhKj4GMvqArvL3dYAkBVkQTIsNxIyeBX4J60j9IxzjI6ztk4Zk6Z+BKaoquCr
         H3tbjR/8Eh9Rh2sfU539IrNitYJw/GrvxznwlvXc+hz/2Bss3Wce6D7HCMOM+rbwJCZq
         ZBTDlc4zL6A0/fe39TxdlrvSEXHREDiPdcKI5DgXzt0F+r62MuFh9b66Al72yAQmZFB/
         PRDusxQXRiwAUH1NB/33brlqq6P+V855l+8yJMgskIB4eFmZDFNeXjD2Ep/x49lOomiD
         2Dm6cv0oPJiUhiL2FGqeCfulb2imtYAnyo0wgH57TmwoX7AUJkvA78kTiOthK4oM8YZp
         UIrA==
X-Forwarded-Encrypted: i=1; AL+hErGfi/tBwixbkj2B/roKIwSS8JR4nB/PlCz25pWPhwe4ocFJJVxc2ey9TlARkr4u+uWCvM2HYWU+YMfvOi897A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHe1TdZGeA9PtaJmdgi8+WeMRsRfpRWHsUne3acQM7xzM+aEdw
	fNQZqPp1/QYu6lVizqEzB53x0amcz9q5OU8jIjkyjvuiPRkdMwUqGlChq/qDUtLNvp1BXRz082q
	P+0zipRx6/VeFBRUHSsyAiD7GKcVKcxEz0LK23vPfqjbjDzZKR5VQ9HimRlX9OAVCyYDZ3Q==
X-Gm-Gg: AZFdTZe9n9a5DjBCGGDE5r4RuVn8v5K548q04jnawG0Wo8iNDvkRpuhqcSAmwjhk53c
	UuP8Iee3WZHkoi6u1G5+ClvJ4bTs8BQFHvIsxMx9FEJqVDqiZUcAWDoRKU2/cppaVlKEwhsw4pq
	ogAl/IxLHYK4Zn1yzd8N6MOhMxZUxUMK5vLLMWyJYVc+vHxEIREtlJ/NxUDrALnRtFgQwslCshN
	1ZHfu42ccxCIgemMX45AW4CfYdvmVH2WXvN2WvivtooCNKR586C9hzDKM1WwZ+pIJz/ewGaCep4
	/Sak0AC0hMnxjIYbGmdhJ+xqivqh54ovB0GXQNI2MIYpTqloWjAPZBrpuEd3gotF1xx3Vk/58Ro
	IK/5aTuhweXHGIDkVuukAT9QCY/+rLL7noNAHA4jw1/KX2V8l3apVR7wIjEInz52shCew5l+qdC
	7ZtnDrz8gu5yQJQ5c71As=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705398a91.0.1798611379475;
        Tue, 29 Dec 2026 22:16:19 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705364a91.0.1798611378970;
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:53 +0530
Subject: [PATCH v5 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-19-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=SmvpaKHI2UygxltJXBJeITH5IaTHTmIJvbvLlpPpoVTAbo38fDtiZdvSmatf548zXvg4rmpRJ
 Ezw83mJnSFZBbu1/isUcH0HS/jcb1+Kd/qcEJNyuW2viSbEkfvpoSfK
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyvnD3rGCb4pi
 ioLd0drZ+v6KJZfonB7PkfDTLuS4rzVKj97Y5tLi2PkrsZCr4DeagXTKc8u0QolRsboYXYTvyCi
 ApFekOvRW4aewt6z5Xl8ug/iA4+s22zPZe0rgBr8TZNc9ewaong62y+XtvkCJLgjM6zW6iLTe7R
 WAkyTDXY7p4warJQKmYnN7IIPhAVasagXOSkLTtVjfcxWCBgPrgZRdqtsCceMLglGN4yYwx52Sk
 bZBBZMaqekJV0Ccv7FflBb1gWP14m7stO6oAOqXg49TxyOjwqXPlh/Cnh7nbQ0HBS9VE4zqSM2p
 h0Rr419dhe4zXLF5MxuZWxnZkkeqaQ83TXpnr8/MMGCvzoCmc3hJwu+uk6ZOJ36v78tsf1xATcx
 i6nzeDD53NhufnURWh1i2s9xbsSV1oRi+pE/ujyxDvRYvlyYht2nXdccRvs6lyo6gjt49ijIGkH
 UiJfdR9Tkzi8bKTTiOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXy+jh38UHgRrl
 SdfwjA9F6HM7kJ65oofLihp5fshyQIbOfr8dT6q+bTYoIt/AD054kmJoknH8RNJLyjOuZwOrbms
 dMpHy2y8Q7LxL7o2GwwQOQAzSyWsDjo=
X-Proofpoint-ORIG-GUID: kpTfLMCCtk4XYdWLj10UtL37hqdZXsMW
X-Proofpoint-GUID: kpTfLMCCtk4XYdWLj10UtL37hqdZXsMW
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a1b4 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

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

