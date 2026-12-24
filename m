Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091864;
	b=jTNNJMQ6w2vw3xyTrq0/Fk+dZYycN6s+B9RCgAI5hxO5cBKRLGIppFA77oaCsYcPmV2K
	 ulDTJu173B6TihXPTNEjdLhUrzCFEPPmsZJaCGEFtEHvwNWbs9pHziY2HHGMdjJq2oUiU
	 YffUQWx5bC+qApPiWCwiqvxAkt3GThSXjRXKwn2rOWQPMSLR2RWV8KcZlIVlkG9GU25C1
	 P7PjykFJuEoNu6Fo6+8xBUQKm4XBaTVG8xdL08DEtjZ4YrDzyUMcXmSBoTeDsY+/8gcKn
	 oSocoiUPMxQ+5Pp+W/0ZbWTrEggpI4oD+wxSt3sM9C2aW0S9ilwnxKksy+3R/PrQj3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
	b=lrXEC1T24RVpWANxTyIZJFj2MmXxIVU+6kkUtCEzN5shtdNTNpLqrXJbPKqRfOMK2bUH
	 JycW5EZ1zal4Pfa+LLB8q6JJTX1+OHuIKvYnilYfGwNgikfxoYuCZ/N18naTGx5FAEZ6u
	 +t23OLq6xJwWp7+TEo4Gj5LnMMSgyAPYtkgLSEgWWKpO+7gmvbQ4ks+5UUweNsH/7dSO3
	 IeSp9O+wrH8vSOidiadQaFc4kltp7kZ+j5MBZV6fgGP7Xl1Wj4eoe9MWw8mjzJILKk1sl
	 PptiHJqot3eKeIpYTrqs4ZHUu4LnUE1DMXuVLVr8GMzdsWebMzCD5wEJ76bHCoOeStw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2IHHlSJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4329A606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4329A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2IHHlSJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sb0Q2770225
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
	n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
	gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
	emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
	kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
	NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
	gOnpvg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bu0qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f245ba4efdso1374340b3a.1
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091863; x=1798696663; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=E2IHHlSJes7ZdfeDnHzqkE73oF84v1Q+I99yo2TgaUe9Eh+Ualb05iOrQrvom/ppyy
         TCwWiqAGSNfwZInHIDu68o/jem1q6KN2gtaZ0d/Ek3iVbNfZ6g+SQrPGR36imwSTbqp2
         d+F8Ytxz17TGKf3WQiE1ddKpqXnW5WeNCIB8RstYBSu5oiMkYzTdYlaLZJriH04dtInl
         wk8Zk+Y1Ui+Eeu9t/yC+sSYj9GtalQki3urYEg65SyF6IbcEbcE1YpKIbCUDnvOTeVIU
         lTDemw3Z188McjK4xCU7rx1hJGO4zvmm1mQUZ9hEzShx+EScdsRhowRhVOjOmckaP+sM
         cyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091863; x=1798696663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
        b=gB5TtjeTKJ5pJ3IpkVXC/G1mySckp38BiYjOv2YJTmahk4V5NcVrMXChyyOkI5uVTR
         tdos+38jxiciRKOfPdBTXlj1YH9i5lVQhgJJje8d54vxFyzbSutM9YZ9/nMv1eKI3LX1
         LIy+qPkSgkePjnyq1hVsYfxlFs0qf18BxItoIcYmgSdIe0oqUC9ks5YN9JgUasboSksP
         rrs1Wx0iW7QhPzNPhFiOiYUBDer48cpxo6vjU3QpL8xSbIJiA0VkYBSsusIFMaMUSI7H
         b91xFRLxz/8ComL7JTTXJS2DSETodq1XZ1YIXr/6fOddeAzKhw4x3Vypr5oK+i3wXZtY
         amMA==
X-Forwarded-Encrypted: i=1; AL+hErHru3FbrqAyRgVlzLfI3RrDCOVfBZ/MfTxRiOU+mr4QvU8b4a9LsP7esCFEXpLpj9V4Ir3UM/jU12X1zb94kw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgzM/AXszHVCxcdvi/ayDPFwNcIpxjhD6WMhzeXoXtpRs9xxlb
	w84XA3rWa0Rjx9/YgxEmjEKqVXVI5PFuIU0PVgT5qGbb7Q15ZZaLaG9Z8+BnPZTQelj4rdUiDm2
	sfhwYNuJsjOf2cai0O7cWE3PaNb/O2BtJU61z8ijQmH+8evnA94ygUc2dDlowSjB0mCzI1w==
X-Gm-Gg: AZFdTZfvoYBSVmKCx27zYMiYR/9RkWFIUXEzG44+qkO+0LDaRGDOnnLEkenTSgl7bdR
	Q/eRbXA5pcx++LUqGgt5rzywdoh5Fhch4za+eKW5prOdvKgEqyhBJlY5FNr4wFX5Tk9EBUGpXT1
	IeLNpmq67SLljcU/CepuBRtl1fzUJa9G9ZOWtnd6bZF551yTdIZUiVHGt8CTvOMlAbnSYPcz6QQ
	qlFVKzLzi/2Fj7qiJMTrSOaaxweB2BjT/50hlAYAbzuNgpCYh2hhW7t1AIWqsICPLaq48tYXdCG
	dS3X2+whrRAk91LomGEULfY2U9s9/ewAuDLTf1LZwXd/u0lhGXdrBfqT184jjn4eSVrBHWBf4FS
	rtMt9wfZf5aXo7arvLsh4DyO+TKD3qKaIgBNmaETsWROQ4g1uGQ3EeTm0KuwYUykJ0GXmdbijc5
	aBBP6p7hPy8K5BaIWmLKM=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286426b3a.33.1798091862480;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021;
        Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-ORIG-GUID: svcCReQkcN5nqHbCppDN9afoPc12TCKL
X-Proofpoint-GUID: svcCReQkcN5nqHbCppDN9afoPc12TCKL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0s9se8CnPeH8
 ZXmDOTC4unWEc/jAWIj39F+Bp9+FHjobWJTy+4Kfhxk2U+Dd0Yzh9HrQqtZE5xgZ/444k1W7PnT
 6GMbQoQktMR7GSRT4MN8co1BvoYsy6s=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2k6L6c8sJjme
 VqwZClck9sMKOt8LfgnbyvTL0Cd0mCNxNXzD4oaklVwO13sAt0QI7/MK9NR9FgN6u0xrWZxXbj8
 1Qm1WtCaY8kQraD2iJoCzMiPtHcZVqK9C5aSsy85uTotjlrCX+/KPAMBPzkFfUXweKlyPUPc5pm
 K1w4/mXNLC7bNb5uZ4s2gLlwyhqtCLFRbMf6czqQg7oH2Ln+L6268odXxtqW1posNeRdMOkLZ2q
 zVPZ15OphDDu0C3KDNOEZJc57ilVgn7P4o197bWhdrO4TzeSU5gZo7XExRgZ4Zle8KSF/EzWbXG
 ZrZo61L3fnlYOobzfIL6QMPajSiZGE6a+5kXHu4KBRkZ72NQROT/bqXY7S1QpRlJwme6fbuO0fe
 TwNOYK66EWjLIP7Oax9MmcHCCjJYxdpIVe2xqlayqxlRvzZib1U9b4wfbVzHJlUksCJ+ZKrsyXD
 nvZ+I5Plly8KyCmuBZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

