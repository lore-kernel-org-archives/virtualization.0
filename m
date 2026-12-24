Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091876;
	b=h6ZMzARWSo3/UK1dAMZl/X5YkNxGzKTjpJh1H0aZ4Iyrr1MN9J05IYN4TWx2aCZEUKDq
	 i1eB6IEDrp5U7pCtYVQ/7SPB8ef7jwy9gX9pr7rPe9fVOwP2DcncALnETPHDIXE/ltypI
	 arLZML9CKkeWAusDldRxLsYOWx/YWfTfr1GYy4p29U1qDYtz9i8qqKu14ZHnPR22ueLao
	 HeZ8mvZQYxJJuia94czvu5dQu+oxP5VPMe+Hizlw67+IwuXbA/Cg+23XVp9dAEWvL/ooc
	 m+AN0jEmveuG8bihRa9b5M5uoeJqiCgZPKlAYj74d9D3/c3ETYIwFlw0w4FsVa3rQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
	b=thOl+EMNScjMbUsSd43IwjdoCEZksqtjUgpuuS+L+BZDL8MURrAlP1iQe3hJgtsY3rWm
	 o7cgVbkDST+YR31CbwZQvuSKwhE7stN1jkYfdoio6/UpN92elnEik1vzZQusVwl9Z6DIo
	 Zdgwttm6aVJLaEd3sQTZRRsSkmQNIVSE/GaOFSLlkR7TK/BAY3Ql0zc7WWKzeB0dpVUnS
	 c4gfmRMmNHaxIO/DdftRlfGRfxfjWH9kTNFKMGtzla21Yi20h7wy8R90hNNBUu/y7I9ls
	 svGivbwVhef34xQYVi0XNoGZOwXZtY8wrl7LDlMZ6L4ptyJ4yQ/iK6SOyfXvXy3P3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouPT3e5N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nfsp9ufp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958C2606A33B
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958C2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouPT3e5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nfsp9ufp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SWr02278801
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=; b=ouPT3e5NAG6bIajL
	YAIIRLOlLAutPgJSRHP/K/qyt5gGq4a3o5cZTd8+CTNIWzX4854SzSLAjc6h6bFr
	YERSxYBbR2WzUrCL5nRrbnreWcYIegDhzHNDmafP18y+OJ46KLprTwBJCJl9Asbk
	2wzgl3HEskeqOEALy2EdgYjlpIXrCVTZsxJIP+JUtNX6ROXyon3kLmfzquSHVT6R
	AG/AvBFKRipOsJrOGu2QJ9VdZvqI/qG+ySceeS1Wp/nukiJ4gVd25RUVgqsGEBjK
	gU0/5Pdhbn1L5PJHsbo/EevTl00PC5RJxHJgX32i2eRliUwZJA48Ek02wvEG1SN6
	Fo5PGw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw716jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 05:57:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f24493769eso1432240b3a.2
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 21:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091874; x=1798696674; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
        b=Nfsp9ufpu5C3NXxFh/G15zAaDvAglmjpE1G3Q9FOIcQOfujD4R8NSpYQFJ+JOgGtWF
         BqAsqyChyKQN3Ax+5hea3J3FhFwwGEoXx/5CXOEu5VwOm5rMnFrhcwfBc9+jOz6x1hHx
         gAd4tKgKEg1hcVUvCkVXD42ZTEoUbedyRbkA5TrQJZYylkc/BgtvDQKG8GMJ6dFhCXy5
         q/MOwBmuxsh5pq9iNe9PlTnRZj/zJzlp6Yioa2JI+UyIyLnyKCilut6Tas8He8rYZwqF
         uj4QOwzXce72g9JbqqJa/ENjEJ+22xq4bBEZAkdA2B12zyenjaPKIHhRLtAme84WukAp
         LhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091874; x=1798696674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
        b=s7x3OQKRAlfBn+IWcVxHUBczl/JflNAdLlUOhPAisAzozx2r0UANiG7yNZsdHkxhpS
         DrbgtRNohgg4wCULAzaqNoo7RNnM3hUtp8B4xXIlI3jWGtb56fTVAO5wXn+iwMQDYr7S
         dSqVvavnqxfIm6zH7gYzYOOgG91X2eNSAyr6vkFwqgmcJTzfrX73OX7ztYtpEhqoEd+X
         Nu9Sylb/hDqzBh8gtoFQRH5lbPA6Xb6+bwDcSGQipoN1jxPD1OYo2fkKlykjIcGnzdGM
         9oaOkmUULkKxk2MLXwmVwSU7OMqI2v6zexCRL0/ipSll6VuYU9VkX4bMSiGa+IRXeJOM
         Wg8w==
X-Forwarded-Encrypted: i=1; AL+hErFLpwSaKtQbVhDOpfIxllRj6d0IPUUYk+NbOeqRk9jXSQMGExMgo7NQhzcgB6V/kJdtLJYBriV45yZoQuY4Tg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGrM7RQBSnfwdrtmn4BiYjoSXPTzdXYHn+a5bGT7HbQBqC9q50C
	aLtwWyYSeh2l+yFYeMghXwzeW3Rnp+MMw5PUGyEoEY+7Wcy/6nkUG3QATVhw33rnnaWLbHlHm2N
	iWuyDqoSnsJSZiDmgYT2m3pshLBpPNTWbBdSG02/P7xwFVZH++o7JsXM/svwgo36B8CwQlA==
X-Gm-Gg: AZFdTZehJHtQ2m4jiIkwvChJfC89AVdVhO+iKlHeVM9P6Kw9fU1ZC3I1HMJuhZ/m4Z7
	X51Ilb75wAq7LN506UpSs76WOfxM6R0XDxNvgLmMmGyfXQ4Zqgo4jrrYCe0w8tPXCIiQ3VUK7r8
	PHX5ovoHmsc/4kAEXhoQERPku7uBU994Kr4PDe2SNtnGjotU9Ll2DHuAox3IuUOVYvGUtH82lIk
	/eVrcquMnvPws3Bu2iRSYj1PlthkFySsKYKYorQKduJRaLrvYRuW35FBuOPT8B+RXZXgW+VH4OW
	VCumv5fGhSLCtDeTsgwCZRnVOGTfUDmJ9/KmixjEY/3e7B6hj1hu1u2YroKIcZz5Me9b8NgpFs+
	B8BxGrK8exLKeAehX6fif6UqounZ0agD7jw2R5TMfABZwAAfaA0W7Zuk4BOXs2eYvmKENu0n00v
	AoaZvV6nLWbF3QqiUImY4=
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f274daa0eamr7015504b3a.47.1798091873390;
        Wed, 23 Dec 2026 21:57:53 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f274daa0eamr7015458b3a.47.1798091872843;
        Wed, 23 Dec 2026 21:57:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:03 +0530
Subject: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=9949;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=WakrHLxbx4isx3kE5LpqLXlW3V5JOMzxkeJc3JzB2wY=;
 b=7kYYRDyFOhwYasYr7tUD7Xgrv/7md4krxzJdQMXsem5ngVgOic/qepNu8o305cCfzrPng0/vV
 Kb76aW4UvlsAv5jcVYUmxUE2ZDNVxbvV9Si9e0GDkSlJ03lE4YEG42a
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: IPZXwCXhCu8LSrq0yWiMBaTuWgMU956A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7mOnKZbGXy8r
 YjPBTaoxsuO6zFgfzcwRQt2W3AOwecDvg5C2oEytz4Mb+P/WZqiCp6tD0l0UFlByhUVmwuxIOhF
 kVamaj08NK/sLCUxGZ9HfRAffwnLOGZMqG96R3HrRxkjwAhoFKhWLn3ywkF4TD0o5bJD70QGsUs
 emqVgPOBWstIv1cnR2TnXD+F8vbNuf6hivqbL2KgWM11XZoe8giSHyTqIrQI797Hs25aCmLIhIr
 R8NhtvtPhKR3SLZQpwyCBCk4BCcchGLNR5bECBtBFlb/goiEJ3Od35oTAeMhtoJYtqZCenwW2AX
 gJhSuzJQkAuMdCP2PQpGdORFqL1tAFuFXStjSxOQp9cR6zZx8McoAmSXdLuHh91myvOV50nmPXA
 LMtEOW8R8PbG8biV30FmF8rA9b/w2mHayfDSZuT7pXiox001DSCRjQOsi0m2wXq7TGMPkztKogh
 OUcEKjg4kHp0LRxsWRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/Z9yQo6Cu2f7
 Y8fYi4FIBIKDlqxKWwoYNWb3GaaVn/N8ThCK6fwfhdN0OYyqTql+yag7P81xASVF+LYejVotCOP
 GLT8XQDvHiYchSxZJXmvvoTCuI8T3v4=
X-Proofpoint-ORIG-GUID: IPZXwCXhCu8LSrq0yWiMBaTuWgMU956A
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb462 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=vS1U3al2Kfd09dDMNe0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add a binding for the Qualcomm DCP VirtIO display function.
Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
indices, and connections to the external display chain. Firmware-owned
display resources and internal paths are discovered at runtime.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/msm/qcom,dcp-power.yaml       | 115 +++++++++++++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
 2 files changed, 292 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
new file mode 100644
index 000000000000..7ece3c5b92b4
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
@@ -0,0 +1,115 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor power and VirtIO-MMIO host
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
+  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
+  channel used for power notifications. The VirtIO-MMIO device is described
+  as a child in the DCP address space and references the DCP power domain.
+
+properties:
+  compatible:
+    const: qcom,dcp-power
+
+  '#power-domain-cells':
+    const: 0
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
+  mbox-names:
+    const: dcp-power-tx
+
+  interrupts-extended:
+    maxItems: 1
+    description: IPCC interrupt used for power-notification acknowledgements.
+
+  interrupt-names:
+    const: dcp-power-rx
+
+patternProperties:
+  '^virtio@[0-9a-f]+$':
+    type: object
+    allOf:
+      - $ref: /schemas/virtio/mmio.yaml#
+    properties:
+      power-domains:
+        maxItems: 1
+
+      display-subsystem:
+        $ref: /schemas/display/msm/qcom,dcp.yaml#
+
+    required:
+      - power-domains
+      - iommus
+      - iommu-ranges
+      - dma-coherent
+      - display-subsystem
+
+required:
+  - compatible
+  - '#power-domain-cells'
+  - '#address-cells'
+  - '#size-cells'
+  - mboxes
+  - mbox-names
+  - interrupts-extended
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    dcp: dcp-power {
+        compatible = "qcom,dcp-power";
+        #power-domain-cells = <0>;
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mboxes = <&ipcc 13 5>;
+        mbox-names = "dcp-power-tx";
+        interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "dcp-power-rx";
+
+        virtio@9be8000 {
+            compatible = "virtio,mmio";
+            reg = <0x0 0x09be8000 0x0 0x1000>;
+            interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+            power-domains = <&dcp>;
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

