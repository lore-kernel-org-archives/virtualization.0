Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611208;
	b=ddnneMKiQLYm2jqp3G3QHB1bDGbLhCyRuX5mjCGRAQQ8HAUFHsbA5Z0Fd0S2Mw/6ujz3
	 PfoBVR713gUCN4YvfG68WQTJzH7pjV+AhvpI2+gWPHurOtQUHvAPEjawuc76Iwvo6V0CO
	 obGddY7mMFA6PDXsZqxRuD0WWfNrVMzGXb05H/MuSMvpwlFmwFqr1n3+mmGho8f8df9Qb
	 H1MfHKFFnBPusJjW2yzvU8ZThwEeLE15FmjyUgUiPdTwPR3AnRVm/3m/OoC1K2K4GL7HE
	 rENm7lr3p68M+FgMxkxJgV1XVQtd3QX7gwyohQgWMilNNZ9lb0UjexEdRr4Fp5kAWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=;
	b=o+S+tfpsZ9bOrFpG5y1odwVRHsdpGF65hYHe0VLBR36sX6dBf3OkJKlKlRsIRwux64aM
	 0/E51/9vV9mP62PKkzKyavIqaW8UBByKRz8FJmGgp34T4KZvO6jhGTIfOkH21sJ+FxQpn
	 vho8YN9NjN28VOR7xkM+hsbNPX+ogcUaICDCUMTcB4Skj4T6i4RsdTxsauVBcyfCs40az
	 12oGb6eIxjNW4YHSwRVk4xnscl/PWOdtd0Z6uejDMQHEmcd6c9iWE5IIydCgjolpUMtEc
	 JKEfks0k8XGV2o+O+Xl3BpVekvVl9VMURuyNeCiPSnfIR6SQHp0YMs1zbz7ZBWMCJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fz7TS4ci;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LawYIlGl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F36A606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F36A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fz7TS4ci;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LawYIlGl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbT473092522
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=; b=fz7TS4ciR9GS+hgi
	2fow1H59E2Bc5tw9qc6a9VSy7COVotArXvIHCdiWtGP1IxlJyA4O+oXHCdEx5vLV
	v5ykPJ6YreOoX2cCcfvBubNoZGhtjoh9znwfmhzmIWhtL3hsrlFKZlT8E14MCKCP
	9HXy+3jt7lJvZIvYsAoW8DHSD7ITmdervJo8YVCZBEASSB09tzo2oGJztKZSY1Rl
	Be9QRQOctE8td+I+TY0+ot9VWydSGJHRHjZQnahCzc6aPFnFRdjdSucXabxJ/mF9
	CxjFVna12DVMh4L6tKC5vGB3t6lnL7t1z3lKn5VbQSshYDeV9mFcrOPQKhFSE5/1
	voQpkQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh8su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso3466942a91.2
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611206; x=1799216006; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=;
        b=LawYIlGlM2wcW0Pna0v4uupeA2Rjj3sgXdvaXRzBA4OVW9nvldpyTp5Q2IO73R43OK
         mfWO82fiF2QCEmoJ4XUKgx9wTK9RB/NeXDXjmwEy4YFYliJ+YVDfmKpKSSW7f4ezm75k
         h11jQ+eBPRM1jbcoy3LKy+PnChFDxi4/0szcqFLAiI4SsYO+BlbMH4fhlgJkG7tnMwCS
         K+FHv4jwBj1gjI5UyrHSWQdH0T4GCly770s1VmmEDGobVehsNHcGYOq3MzVjd3S5lQ8l
         IX71+QMiWB6UVVUjbDsRUj+Qrsawv0oSiwxoZarr1brPIl0IfWBKvwSdbeGOt+WwlnP7
         M8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611206; x=1799216006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=;
        b=y1HNz+x/ve8udrVJmjaA5EqWf3Lkd5+YXnZ33goptTEyKTDqREbSn5QdBHcw3p6e7s
         bmnyZ7FxOhninzs7ctScS0vQ1uogqei5vjyqjTrz/24MfJujxlmhmm9kN+T0ObROhqkg
         U6Uq8FxuttATs1thUWnYlxa9uBQ8UG/UPXlmn2L3QILJ0EWh/D38hKuo+uutVHRLkbvH
         +Z7aPJZzzQpSZyjDhQg+3kSpcV1DgSxIqpv0TkaMlc2xhAJXWGqelw1x+olPwre3d7rv
         UIwNxdzUJ1XqtYYSRfQP4vx9Tk09Ol6v4URyDqgs9lyPJph8bP5CKSRhDtAYXqyLdsfc
         zgjQ==
X-Forwarded-Encrypted: i=1; AL+hErG10atbahNimE0KYd3kyctAaLDDkv9ErDTRcH6rIqyUeCcPKhkQMFLXkA7+o731RgB0c6n50TS1xuSIqugQ/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEja/Kl5jasc6gW6ViYvtN8YWYt57dqaAdV5CV8slRn+HsQP9S7
	lLJFDUgDZlOV5CJY5aqx5xirzgmYICxNU6o/go6eJ6VEcqV8oki/ifB4WoNLmhNXz2xjd9BNbYf
	4SJ32j9DFlsYzfnhKE775zb8xxC3aQxZqCTxkFuBd3Rh65BoJxVyTz1ThgCbiiso+ahPygA==
X-Gm-Gg: AZFdTZf6e06VXWbwqdlZBeUyhEYr/8V2HC/SNtLkqZMXDnuBc8hyAuwbTzHmu41uWsR
	HTNdLIRoc03rW7yteeVPJoWGAGEvrzuTjfabRfoiPWFn9X78cmkfslF+3EbZJSw9s0MMm+r35Jl
	M56gXGbWfE43pYW8w0mIltfhwzG91FFbsBg8q4mQNpgzPfVGlRdlO/39Rq0cRtdRIOMZUdQwPku
	/vH8BN00TcV8spMlqQkoC52SM+U8IEtauyyeMGJAt5rEQhckYIP5xmml37usj9e++KWV1tceHJa
	SWXOhVaQNacFKyC8RFhBI4kdwqMqU7bZ3c//cc/otrbn0aK5huypxgT0mNi5ZEZnfBHzrmTJcOz
	NxeNwxn1v+NXjTvoiUkXdw6OZNrDuAUwWsSqGkxp1zH1tSVRagZ8TIl7uvLy6qQNn6RrYYLckcK
	EXKclJhiEonLCYWXb6+Us=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr18831559a91.40.1798611205454;
        Tue, 29 Dec 2026 22:13:25 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr18831535a91.40.1798611204860;
        Tue, 29 Dec 2026 22:13:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:37 +0530
Subject: [PATCH v5 03/25] dt-bindings: display: msm: Add Qualcomm DCP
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=9431;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=dno1k0T+IDHvkZfK8Vqn+nR4/l4XBefGd8bdMpf8wv4=;
 b=oeGzI9hVNbZMHl0M/AEjxRMAAe+1Jcvqs0CMpPnt/SlcMbOFGfvseNKgNtxmhtX+7NlyNZlbc
 iZp1AtOIgtlBzutWla+m7rFkJ1Oxd+/6qFCDdx3bhcm1cyYvsCELjur
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: EUxwp-Kkz7IS5fDumnrKexy0t4gA_Hq9
X-Proofpoint-ORIG-GUID: EUxwp-Kkz7IS5fDumnrKexy0t4gA_Hq9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0c/w8zxy9o26
 Hbmj5llcBhKgnD//AsACJr+63gYmQmOCAXY5FqH8i0mJokN3iAsJv8lKmbDVOsUIlJe0X2DwM0X
 qT9UT4sJln4AM/DI8XSsulP1mNNspOc=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a106 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=dB6R64YwfYTWQ7mHNssA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX1MzkWZlaNTYi
 f8E8xVYw4MyccLm6zTbzlPGsIadPgloKj5fNnPmxgobUUDgS//RJ3tDBBa8tnFr2ewPgkGRRzJP
 JFR4zeXuGMXTXfQQ4yL+K+CCfxP1byxslQlfQdaTTSFxv9YsuZXMEBxOnBwB3qTed9/cH+nxqwv
 GQVJKkI9vA13vlDeDbPrZnqEqxlJTrROR++v9Jg1zpsh9a+eFB/0zmx8GWZbO5/b9dwEec0A8G2
 rV9gHuXjWQEq5cYeFK8JTNfoYAo+cmfrbFz3lNBiqqIQCzrE7YX0aTEs12HA8zLQT+brBLQ2lbu
 /DrrvxJwGDbMLJAI2Yf6p8WAUubJ4T72Co9hv8FGpiXU0RE688/srp6yWvi2or9QZd8ww59sgYL
 MDm7YoaMfWKZg8HzHIZrzBc46F8uO3L0wDIx+beBXiwpCgkkO9tv876UEtkr1BODNd2JyjhlV0/
 Xw6LvKIwiG1FruN/jnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Add a binding for the Qualcomm DCP VirtIO display function.
Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
indices, and connections to the external display chain. Firmware-owned
display resources and internal paths are discovered at runtime.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/msm/qcom,dcp-power.yaml       |  96 +++++++++++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
 2 files changed, 273 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
new file mode 100644
index 000000000000..4d827d39c711
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor (DCP) host interface
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
+  subsystem. Its host interface comprises a VirtIO-MMIO register window and an
+  IPCC mailbox channel with an interrupt for notification signaling.
+
+properties:
+  compatible:
+    const: qcom,dcp-power
+
+  '#address-cells':
+    const: 2
+
+  '#size-cells':
+    const: 2
+
+  ranges: true
+
+  mboxes:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: IPCC notification interrupt.
+
+patternProperties:
+  '^virtio@[0-9a-f]+$':
+    type: object
+    allOf:
+      - $ref: /schemas/virtio/mmio.yaml#
+    properties:
+      display-subsystem:
+        $ref: /schemas/display/msm/qcom,dcp.yaml#
+
+    required:
+      - iommus
+      - iommu-ranges
+      - dma-coherent
+      - display-subsystem
+
+required:
+  - compatible
+  - '#address-cells'
+  - '#size-cells'
+  - mboxes
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    dcp-power {
+        compatible = "qcom,dcp-power";
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mboxes = <&ipcc 13 5>;
+        interrupt-parent = <&ipcc>;
+        interrupts = <13 5 IRQ_TYPE_EDGE_RISING>;
+
+        virtio@9be8000 {
+            compatible = "virtio,mmio";
+            reg = <0x0 0x09be8000 0x0 0x1000>;
+            interrupt-parent = <&intc>;
+            interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+            iommus = <&apps_smmu 0x15a3 0x0>;
+            iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+            dma-coherent;
+
+            display-subsystem {
+                compatible = "virtio,device34";
+                iommus = <&apps_smmu 0x400 0x2>;
+
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
new file mode 100644
index 000000000000..a67c03ac29f5
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
@@ -0,0 +1,177 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor (DCP)
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) contains a firmware-controlled
+  display subsystem. This VirtIO function describes its display interfaces:
+  INTF output ports connect to attached panels or DSI hosts, and interface
+  child nodes describe the protocol-specific interface, such as DSI.
+
+allOf:
+  - $ref: /schemas/virtio/virtio-device.yaml#
+
+properties:
+  compatible:
+    const: virtio,device34
+
+  iommus:
+    maxItems: 1
+    description:
+      SMMU context used by DCP firmware to access GEM framebuffers. This
+      is separate from the HFI transport context specified by the
+      iommus property on the parent DCP transport node.
+      The child context is used for framebuffer DMA performed by DCP
+      firmware, while the parent context is used for VirtIO transport and HFI
+      queue buffers. These contexts represent distinct firmware-visible DMA
+      address spaces and must not be used interchangeably.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description: |
+      DPU INTF output-only ports. The port number matches the firmware INTF
+      index. The corresponding interface@N child has a reg value matching
+      the port number; its protocol-specific child describes the display
+      interface. For a directly attached panel, the graph endpoint connects
+      to the panel. For a DSI bridge, it connects to the input endpoint of the
+      nested DSI host; the DSI host's output endpoint connects to the DSI
+      bridge. Each INTF index is represented by one interface node, avoiding
+      duplicate reg values when different interface protocols are used.
+      Unused INTF ports are omitted.
+    unevaluatedProperties: false
+    patternProperties:
+      "^port@[0-9a-f]+$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+            required:
+              - remote-endpoint
+
+patternProperties:
+  "^interface@[0-9a-f]+$":
+    type: object
+    properties:
+      "#address-cells":
+        const: 1
+      "#size-cells":
+        const: 0
+      reg:
+        maxItems: 1
+        description: DCP INTF index matching the output port.
+    patternProperties:
+      "^dsi@[0-9a-f]+$":
+        type: object
+        allOf:
+          - $ref: /schemas/display/dsi-controller.yaml#
+        properties:
+          reg:
+            maxItems: 1
+            description: DSI host index.
+          ports:
+            $ref: /schemas/graph.yaml#/properties/ports
+            description: |
+              DSI host graph ports used when a DSI peripheral is an external
+              DRM bridge. Port 0 connects to the DCP INTF endpoint, and port 1
+              connects to the DSI bridge input. Directly attached panels can
+              continue to use the panel child node and DCP INTF graph.
+            unevaluatedProperties: false
+            patternProperties:
+              "^port@[0-9a-f]+$":
+                $ref: /schemas/graph.yaml#/$defs/port-base
+                unevaluatedProperties: false
+                properties:
+                  endpoint:
+                    $ref: /schemas/graph.yaml#/$defs/endpoint-base
+                    unevaluatedProperties: false
+                    required:
+                      - remote-endpoint
+            required:
+              - port@0
+              - port@1
+        required:
+          - reg
+          - "#address-cells"
+          - "#size-cells"
+        unevaluatedProperties: false
+    required:
+      - reg
+      - "#address-cells"
+      - "#size-cells"
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - iommus
+  - "#address-cells"
+  - "#size-cells"
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    display-subsystem {
+        compatible = "virtio,device34";
+        iommus = <&apps_smmu 0x400 0x2>;
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@1 {
+                reg = <1>;
+                dcp_intf1_out: endpoint {
+                    remote-endpoint = <&panel_dcp_in>;
+                };
+            };
+        };
+
+        interface@1 {
+            reg = <1>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            dsi@0 {
+                reg = <0>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                panel@0 {
+                    compatible = "novatek,nt37801";
+                    reg = <0>;
+
+                    vddio-supply = <&vreg_l12b_1p8>;
+                    vci-supply = <&vreg_l13b_3p0>;
+                    vdd-supply = <&display_panel_vdd>;
+                    reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+                    port {
+                        panel_dcp_in: endpoint {
+                            remote-endpoint = <&dcp_intf1_out>;
+                        };
+                    };
+                };
+            };
+        };
+    };

-- 
2.43.0

