Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611197;
	b=voa2ahs7YiV/2Rv1tk7p3EnrhwHohMwCFhQf3p9PWinN5esgjl6oTborsDor0YcG0z6S
	 N8Gf7TlBfkjR2OFM/qDXi0EIu2QpkroMA+5V0aGHTi5QEQikkyYaI37fYMvHrisGmBJnm
	 0ts2FwYHKahvcsqMd8tSnp3tESw869ygImXiMU328CBnTQZ3UqBnm0Ir3srrUO+lYVwIk
	 W27no21nfIvFoFlo3Sudg0zYImDodjSNPCBtNSYsP0Be7aVDtoqL9H4+gbUEaWWKo09b1
	 Qe7dlnHsBZepFVUrUIgEF6c4vLL3YVLgDRKB7lgle1gFSg2CCe5zVtTSp5+ZHy/FhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=b34WLAQgDP8tjHo0/iczFq8Tm8R42CWnqnwVjBsPz2i7nTbQZgrWejPxttdorOPB6cGV
	 NzxjvMmUIVachFsUDGR+/IoZaq5JMkb4jy/tKVVjc6WAib9iGapEUOCfn3U3L4JFQAhuG
	 4uz6ELIHKVdl1tocmx4ulP//u/7yD8Tz86+4Dd5w5ZIo6m92N880fHpKdvLaoeZRAzDS2
	 N6+EQf1zjO5oqupNMvL8Bn5bc5yZkDBKKC5Ao3FAJgm1zE3LLyWvirHyjpKBz96M9JAtj
	 NlJRbvq6h1rtoc/WcOVCj+Fm6De263Yy1FiLckfHI7Gz4cJCACX0wIp37IP9rr/MDSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCLWPB8K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CA3606A687
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CA3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCLWPB8K
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbRMA3608674
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9mnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so9450581a91.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=UCLWPB8Kbed8ScZwIToEtYhyQ8Di/ReM1SOkRjuQIp4Ueh9WhJdZ9STGpsUhlDe5DN
         wyKFIod06Hhi8WbDyv2b6DZ6bOqCaxuwnlOgVk2OwMOnHzr3AfmRCJKiyOavqIztnrAj
         3/naRK5VKGJCSCbSSX4vRseY2YCKs9O6z0SDSYpFeq3N4/v4lD6jeVsYpqhaTUj06FSS
         /avSHA460uvCSQAZWCrLR58xX44d20YFPYG3rGB328dOGv24ZgdU4bXmRnbk3tNgrXl9
         fCti+EjA2YqMzFtVCuRH3nirhHPZGYYzpML6I+PJFuKLy2FHH2P9ki9vL+u68sJAhqAu
         fcnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=bCAc0kFBAEx/D2oKYY7JUEFFTedeN8+pqYybfrFxm/xNzWzTXtznwFaXrDJ1mAVaOa
         2zcinkv2sV10bDFcd3MzCzFO0IxFeFUrUfpyiLTES02YS9VF+ZHe6DItRLlaTY8WMSQk
         NYcIUd1JtUpAjFCDLHGNTXCpxvAiyH7uEL6NJ53U3iB+Hc96m5DWVx5fSfCNr76bCbnh
         GnjAaXV7UIeF78jYg9Ocav3JcfQYeanpLxNtWf07OK+BsfGMWNO1rlf0D34fv7Iy9VqT
         NL2E18vNZEiBiTD/d0lZIc8yEfj1PVs7cUNFidCSIu8HJ5hSR1SHNMrQo01F5PZQFR6R
         9yqA==
X-Forwarded-Encrypted: i=1; AL+hErHjHLv0Ncc1ydpHnemp+JOEXGCOcz5tW4Z4X+2yn4oBrLgqsPbbrAFWGibYhqA4V3FXoxaW8KG98cVP4Xg40w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYdlmjMGx+cvZeQjIpSjW32CluDkUtZmodjierwQjboy1tGgQs
	s7t1G3uN1sKknzHpi3XGpO0xgAOrkyyefHgw7/2rpRaZXP11F2Jo0WgRy6aPRiTebC1AlinSTcc
	R4V8PfUtWXgJKD49QFeXf/0sc5SzzOqR+5TRHbbCwXXd1iyrn4AxfhKZlXpIqj1l9RgDruQ==
X-Gm-Gg: AZFdTZeOmZfX/y9zxtRjF0Nzm9iWSt1Z5ECQYVFLqtznqgXJnlnOgyCwiMLWPNH4zP2
	BFONRjq2zJwbhu9hPcN7l3H5B8BzFFdA9qr30QEQsD2tixeyA0WfdB2PETXfq2RfjqWmcna6MGV
	CGgzkdchqsvlmaj9z747aBESblhdSptz4dGiQXjEdSOyjKV9uS6UxW7F8+A5MjZ2dUOmBNtkLTw
	jOTJ0RwWIE7CGg8a+xj45Y/ctyk/KwSirGy09rLJ4qhxLAdOZyLXqthPPtNG7HWk/XiVwFC+7v0
	VcSx6zUWPMl33F7SGNMDW4A/1nd6lQEOxMDZeNCo26aCoFUwAJbQ3plWptJ8NdI+9dy2z0YbuZV
	668sBCueJFcLkPbcqu8+1vNAXFDTPsk+LfH6RJSRTPsw3u5Ni23qRIT4lwi3zqwczIKYNC/OIhO
	xdh68zD3AB7RWYEiwvY5I=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075174a91.59.1798611194319;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzMgx2PUam526
 x6SwXfyIV/JrefYH9EuncEkJoN1vE0xMdqMbaFwxXHu7UVC5MsiPdmfqRFJ57pv5b3GbCU+K/IQ
 lvmMJC29fv2qvsaIVAjnkNy+wXmA/cg=
X-Proofpoint-ORIG-GUID: a5bwjstO_12zplWaAK8lNbXsviV5G4ia
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a0fc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyHne9wEx3rVd
 Aswr1UsZlzimPA53x0IWp+FsaB5Wgtrdk6kHIQwCTtwNvJCWseW64db0SqjimFOTR9N7DjdXAZq
 pJgUM5nBqG/y7e4HaRLw34GxF8IeQ5STKEy6pADKdw33B3mUd9TAnIP/PfExQNPHS0HSQVUkFJU
 rHIsBZ3Ilp/cm46w5D3TXzdLG9nlhVKsa0OOPff8Yv+6Q6lTYNDWSkM/FnN0BeEotxJmOt/fGTw
 tOU4aqAceNZoocOCwmnVG291Me6HOOsiQnxzI6zb1TXSg9mEFnKKaJJ/o89mcivdy0KYeMXRY5q
 KQaigblFC6nAJSvmMNvKu+2vLigyCImpdOd73TzcrzjVZ4YmOiN+4igzPfQEFoiKqOlxeX8f1Cb
 X3hfoVrXQBg39GERGNd5ewTMSypJZCoO2Qd6/pKebLW3J3CJ1abJHHaVHi70Va8Z2+hwPjThg6o
 5ze8a0uF35bqCCQRKrQ==
X-Proofpoint-GUID: a5bwjstO_12zplWaAK8lNbXsviV5G4ia
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

