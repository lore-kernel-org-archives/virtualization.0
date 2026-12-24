Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092116;
	b=LAA04J/W+wu+bxS+M3FsZLMKBfUAu+01AZf97e9vtEZmCWYy0UdTB5BLCeNJQRb3tngj
	 RRiwpR4GDKGXIg0/nVxHfpnXUX2ZVb+XmyL8ZW8x04ZBJs1DEQx8aRgOnh0ZChV8tFqhQ
	 HMqnH67pYMNOQvJefsTbh9mfBlxa/lbywIy+gwKqU3GNhsHjSRyLTtAVaNxfPDDjS1QP2
	 LLiCbRYTccmZWJVnRYy3ccqUG8GGcS8SYZekcLfLpeb+m8sJMjHC2AwvgbXf7B1/Q+gtJ
	 Abov29gBlksUJ+5TjzC3e1SPzu5bshgEW4Ll9RYRdKUoHyxHgCLEYD0cz5Rbb/vk9dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
	b=Eh11RuZfZ68T5P69+w0kH5SbcwJtFoztdBVldp1VtZzUuGjtVxXQOxGcS4lTXpToVTGL
	 +maSCorR8aJlRIy20qHi3pJvF70kwBjolTh5MkZue2iszWJk+17mV5Jd/XfpTyVSkr4oQ
	 x+gVjHMYSMiYX4Zk/wDRj8eoIO5NFrpH/vRxvpdeV2x3m+/6pXoK3TCkQgH5YbwSM0LFe
	 XLhlmJghsAkN3w/Skz0wKVjGYMUnvsK1ipXLS9rBlOgJGGqBqnGgL34TJ9Q3OGl/TWF1H
	 EckfhmwKiChvh28Jjbf+24UF+yjIIlr6WS/O+JmccEkveoPJba5l8J969bwIppCMm9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ip2bp/gx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZA6s5Xuo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1038606A33B
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1038606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ip2bp/gx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZA6s5Xuo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SU0i274541
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=; b=ip2bp/gxa2df+iNf
	06LSlad3TCQbaVRX0ykPCaAnKf05AEBeUctGQMu1Gpn3BycClMC9AthvJ7VaZv1j
	4qb5FpZZ8LNSkGs2opfiuHNhWTf8xo7uxzF1v3ezpxz2O/PVSID3FvfiXGO4k0fN
	0TtUS1FhbvKz7AMoUQH0rqzheRSpIuuuvqVHI6YtmGHqEd09N0ZYCiIXTg1CCyey
	bOXHvjrg8Qc/WmFKOd+Cl46dNBvm0mVm0YtLG7Y3IKPMQGiOUeHrzAP/OzlyVR2+
	IsjayXF0CcP3FFl+UqYsVFWpM1hdISmOY0iP6REm4ixKSw8TtnRgCengmXEVmxO/
	+bCs9g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbcmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:01:54 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso2023922b3a.1
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092114; x=1798696914; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=ZA6s5XuoVXEHooDtGhWYd7IRFPm43p4ooW6qdTLzS03IR2CkHwZAfz99J/a/o6/FAN
         GwzF9NowpG/dxVElynnI+cbpgh6Y5jh8whkYmFQuQ3RkLCLHs/4UsXYbN8gt9CLXx1nt
         ZW/xUrzS+vOHbbLAmkkVe68uwnVMfQsqpXwnhm3dbwDeUj/Bn5JqkeP/3/OHxYlKD/5h
         aIiJQRkBNbd/lOSi0aDRztX2brZgtEpUpfu+X+1ROkPwcu495hmM/mdgGr31MY/xq3VF
         XyCaK4kOtTssFcq1uHCagrB1AS/eH/uCywZdQf7IEixF8ayq6bM369mzZCBlrzHjz7KZ
         Ei3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092114; x=1798696914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=UuxddD553WqzGuVs1/Z/5Ppp+aeFmqUFYfuxeSj7VsF6AgxVR43CqOz4QYLNKbhDwB
         TQAv6Yd5ntkuSxrNmSgBj7gvFI3fT7eMhee00Od+LAmI6WFjskioaznsQzjYpfBBwlkC
         Z1VZbqmLKi/xq8a++3sIhz/LUGGqvSuC4pVfW0wPoeJFRTOH7pmsG34zx25y5IiGSK7P
         6fg2W+etiwxfRqNUa0SsCsOJWWncP5hLembtLkEsaIj/mOElj+m0wrseqaiR7CGZHXXE
         2lQa1x9XTAL9gqA1f/2C7CWnPQAuaS2zmhJz1/Ta9ZwJmf/pKPhZacdc/uLRcKIYUrsI
         jZyw==
X-Forwarded-Encrypted: i=1; AL+hErHUGvHz0K7sNOIC2esVACTMvhX/MP/d2Dig4Mccjtwt5QeOIE+sWF5PrfGzgMxvi9NW+qMn0OF/OVy9luXRwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMcCZhwcwWC1iM4mKV8zvq/tnBHt02K2SFZLlhDVvJkW29nVz4
	jKFxv7eqmrIDIcmdlE1SGOrQiU+29zDIhjsL9R/dit3jX6I4EVi/v9SaQiHqAceDrK+uTDdb8d4
	LMe3vwqBD+bxhjoq/L9inyUMmBLDAjcAhZZjp2jZLrWFI2yWAp6cmEFSvGvOPvQq25HHftg==
X-Gm-Gg: AZFdTZc0zk1jNlrSaO8D+z/duLUEUT8cHZr0rQKxV0apZTfxug0MKK5idWU6Fdcs8F5
	rq0+W+ckAEXTfS1z8aiQMNAk8tb6AN2HhqB0/YOhtP9oOmXTUxIXFqlhuudPBzFuwdFhvf+oD8s
	TOacwUdxLqud4Awm8VgwskGvUC1SRMUqL1zZ+pMG4NQ9zPur9990E1mxlHg8UYiUg0RFhR9FJIt
	7+4R0CSNIU+5ua17dYfa0ghYvJyG0y3G5JeXPdlOKG5eHpZr3iuMURmOxDtrSQ4UV5dpJPrGVw0
	4bW7x0Fq0bgFLNZtdnrYtg4F6UtGoZu4ZyTDq7SUyTAJkkXlbRz6PKzrFHNgRfmZvVTP3/cARfp
	eqkeqjw8Z/2LOSRJIv0AxIorT8wiZhQo3mfOJKHTpEuqJwoPn2loo065u9HQA45zMyOlCS3PdNm
	K4idVKHAyy3F5AXOY4yoQ=
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123367b3a.10.1798092113521;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123344b3a.10.1798092113010;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:25 +0530
Subject: [PATCH v4 25/25] arm64: dts: qcom: hawi: Add DCP support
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=5383;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=kpPeEJipB8stotueqFlUJFAVJTNiwO2PhIB7ehuYNYo=;
 b=JPWFOfybB2WXqo3Jz0B7KjtXSGYP7fdttrPa9O+heRCOsrXcTdYMawY9aErCMYSHXzT3AFDlZ
 csoW47gyZ6HAtDtpwQynFrn5aRDTCHdrBv1hEla7Pzjcd9907wNPleM
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: GZddF-5pSYpX98AnHsrGhjpn06euGr0i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7EJHban55oYj
 +YMArSOiGPONG42YokD46nZq6IU8NiqkeDzzNME/7ZIXInhDljRqnkPC/uXPUgVlnwjZ7ARYmLv
 Lt6o3MNgaj+gs3uboUPwMUb9U1zitJk=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cb552 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: GZddF-5pSYpX98AnHsrGhjpn06euGr0i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwsg3QvCc6xKJ
 31kXoxgqOpe1LobTDzK+Jk+LyzbsYylqIb1e66qNEs7VVqLxMQLi0kZOoI+doIB//3x+zokGN3X
 K1eGdG90NNWaovp4wwSkfI3lTDXzBWsArVjg07P7vEkvi4iu7zpFozbWPionbSPNANkyhVwv9qK
 x1uCeRQOSJSrqoh/GYqxIEUig9I8Uwygnj7J/1/JtiGLGsGIyAIHll/hicNdpvWNAEn+DuGYKCv
 EPOYXkmlncqd4FqJqEPRoZKIvsfB5GAKIT1+Kz21FJ0J/nfls1BnTj2OiCujRZIu3dsGT2ghvco
 aHRcAG7DOE2BnCDiLMh9SSY7w7os0Jr208Eh8xhLmfxA8g6ZxUd2Oh3l1iHELLaY0Dn7jNWmWDT
 UZo7qaE46/+znGZ3J1KGmBMy8ZGzOZIQJDdb8xPnIR71+zJkK3AoL+W80uHJxty64nOy6+Whlmx
 X90Kr9cLA8QILPQ7GmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  54 +++++++++++++++++
 2 files changed, 162 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..ca4effff845c 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

