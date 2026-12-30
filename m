Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=Et7RvgfBHXJagWu5qApN7PgrjnQmWghJXI/Nu53WcKowd9UnKDFCfytgqTeBRuUIMOiK
	 vJeap/4TJi05Weu6xMmWdrX9INkoJnBC2LC1J3QENA9JhkxyDRfEYyxQBRLk273kyaMPr
	 bsZKE3KNCc/KwaqfXWtDggYFsq+OqIj5exjW+QNzy/Kp3XevYoSNtnezQVyhJ9jia2oAb
	 LB/3srBUjjWC3GFhd6/bZqDKTFEwYs0c7yxpfVgYPdrCekOXkJYaM98jkWo9qapBGkO+2
	 FxoR86750tesaNup1xzdLsxtPpMX+HfVv93O9Hur75GeYfs9dSP4BP6gPEdwNOOYEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=HZvS5A8G1RdhxUrFyvxPCqXjWnV/qp85dEKKrSCYyvl0l9yla45nozoQeTt1ZEZjwRlM
	 HDPoHJ/8KAYEKbPzfbd7M/wGC9jh2OHCNiN8xI9kXUEUiy5xNE3RJNn0x+J+g8o/9DOEb
	 BEKWn4JELsLTva0S2sFbxl5j3Gp8jTZrwOF7APr4e1lw98JBBJ7P0UVzbXmbP7/nlEGZE
	 BpBe7XEVrGaocpQk2dH7Q5vJQJ9D3kJGG7tAL7J8KbAsarUemiXUDqfUd4fbNpf+gozJC
	 bo0m7fehv2azBxXyMGjaRWqNrklW9sghlTx5bxITnmHeL8J6KOEMuKcrPim7esT4lPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJxYbOX9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36C8606A335
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36C8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJxYbOX9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rfUb737171
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr7y2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9454031a91.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=GJxYbOX9o5sJUwEV7oaG+Q/K6ixNZi0P34P04YFcP1PvtESwVkxtRK8dHbelEUW3du
         75lUQmHQKdVTBPOcWrTHiCgEWJ1Cu9foV/Dq4Q/lChdkdOIHiHOx2ueO6Jt8lfftfuzQ
         6miBU0BcSUYnt3KuFamQarUkhh91tpj7RP9JkBGpLcda0ZqCTBFl5Cns0MaGUN6Q+oUO
         MAZiYynwGTOvVwrln5/sr0M1vWabyi9MtRxGfyZn1gZ/Nlv5vUTDEZE4bvZL9XCMnR7V
         rJRwHJDUTVtEiEMyd7+/8Zx0tWNDlpas/TKBAsjrnP9uI9ouvzmxfeN02lNt8d0uUQv9
         zl3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=lPrsYYeC5LjtCodVZGmV57nlN2mFzPh2R8sKC7xBN5Q8kEIND4AMDRj5msX3TP32FH
         j2yI8jolrwEJ2UarXUVTASbKPX7s1HRBJlYfuSea6wEXNcsAi/+tSAkVPCLimeM0g5rx
         9rP/E8YlL5dOs6+R68kLA+AKflUu7FQQS6seLbVhazsGMg/PKFZTMBwe7o7KagzcBgro
         8W6WypIdwku6xmyVgYBdfdjBOA6mgwyrX7i42MWv0NOR4Af0r3FVu1nQ9WQ+XUh9hUwm
         mkC/BxUfbrIVB/jDLg/2Aan45nBrKdvVwoCbZmoV1ZBBum4CT0fvWaS50MJzdT3ErNok
         SLBw==
X-Forwarded-Encrypted: i=1; AL+hErGlX8QwynHHf6bm4yZpHguPf8yAL179F+ElXK2GhMrtYoQ2pelSiVXmTvjmv9EYTWP9P2+7Nt6CToBJyTPWzA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvkJaBNYdX9iyIcmN13YDUR0eOY/NZjjgDQLAKjZfBZDyGZ8to
	nBRtMpXsTZMNWERpzO46w4j8ex4ZKjaqwXFED+Bvb8gN3o+tRNAsba9FeDG4aXwd5diH6VXqPhf
	pB6z0ABRwDlA10y6uevwHzxNYluHvalrI50hIyvfX2ykZDvTh6WUZyqoYm0on3eVnBEHl+A==
X-Gm-Gg: AZFdTZd8+xLu+IfpkHRR3SzR1zJ7mUQcASBF5Rn/nwWUKGM0CgtgpKUnk7eUtbzrZ8A
	MBi3n9mutSTWgjSuC2E8ZOQguib+Dm/eh7MK0j36ZFaILgWbE8gTbJLQnNQk2oSkClY2Qg1Q5KA
	URAWTSSXamUjdXODfhTVbaRwghNwR+3EBzCK+oE6siGafefdxVs78KEuHcrot0/nRe6HwdQQTeG
	kJXDJjC5IDSraR+dXfU1XsfZhagdomtbI0C8p2vqdzO6nlezUpa/navObKhOcs734YBqjnshjjR
	l9v8Z8aoD+nHeqToB7WOIH/BNY8S2MqNlb4rpNlNsx8AbtDRDESuB/2f7z2Es+Uwa0VLUBDm+f4
	G2PmJ+qopTpfG8qRQlRybNoepUaIFUkev4ssWGRJSfLfrqlQiHUnz13V15r7kM/RGFQtmczFMgs
	b8ahc1+9FJfHdDYDXACUc=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319114a91.46.1798611390593;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7GqN3iqqZdzH
 Bh29z/t5aPR9SeKeBW8alodpqG4YwaD735fMfiZaNBMp9LRMNhZaXb0IYt5otiJFmyxmUtNEuVr
 xyVWL1joPaJ78KiHZvn20xzHbfuJsvQ=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: aDBzjriY1ari7xRcFwkK18DdpVxTUAjT
X-Proofpoint-ORIG-GUID: aDBzjriY1ari7xRcFwkK18DdpVxTUAjT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX+lqcP+ksQfbr
 UFP8uQGFxFQ/DxtpKpJflUgPbbRRoThAVn6POVkZHt2AIHOJeG6GkxeYivPVR4YRwzRqYyWQM//
 xWpNsE71q3wK/1ZsJjsuz6cDpXHvM7dLbvkDbDurB8tIpK1qy5z+GhB4wmcqqYHd+d7N/ufXMAc
 U5KmdY7VNnUzWLpvyLdSNjbzMBAPnFP4CGJVV1RHcH+xh+K310HpdO0kH7zXjMYbJI8QftYYlhO
 q31cmTEz3Kf0fN6KBwGz0aukDtYUYLkWy6BWi+Yg7FSTp/A46mdA7QOtfOnF0bJq2JwcI321RHP
 5e3oadjMaMbNrYRjeBH8nZoKD1C96ZJdKi2NY9FjtGuiOm/vp9885qM+mlxSNxXk0d36eCSIdt1
 +lnhSkk3Xg37+QV/ihbqL+jhCF8U1DXgCbNfqf3Zm7sFgezAwxlkuB63U1bpgvItOWfnQIqppwv
 koWQdNhTmcWOSgZz7fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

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

