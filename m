Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611328;
	b=CV5+kF3kX7OBpwfaQKp5bLKooy0BsIBeOi01t8WBA4dM6moG5B+ZIo8o1yW+ycVrNMAx
	 rleMbtkVtvfR+Ws2CrbDDk5x47DFkwxD4KqGBkloXPM4pPpLfwLTjSU3dBe6WrQpo2Dwv
	 SAsFNBzeQImWrlo2RfSL7aFwLlICImxl+PWbdtFYtHF6OkWoqvokWKz3EwHU8M3phrJ0S
	 FFTKC8Lp8bGf9be+y9kYKXduJ7p128lfdPAPkdnmm2ZsvTHCswd1fpnEu7w+BVBUxDrbL
	 8t1VNgpCuV5Q8GOl9RHzg8COKLy6rqjeBoB8m9yPWt9Pl7bdG9n9WIdvuFi4Gm1phLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
	b=jihVBAnqZrQLvcPIzND+fjBi6jTrPHQXiSsKo6CYatgtk2LlnrN+cub5bxTS//ih5hVK
	 vOWikmkBPwBv41qY4IDzEHGtRCh2A6j+kBPmjBniMnLd/5AMLEb1O8AwEEesA1Mz3mcNb
	 9cOeOinZX23cFlohrlJen1jVe0sglF4uKttHU1FHeHZwln0hBEQIKy/LTkKiii+7SC0Tj
	 9QMUQBHUokc7QshrFLtOBvqYV952PRJVGA6K4Ny9GfH4s+qcL5IpD3T+NhnsESrZxhRDe
	 FuXOMQJwgKpm5WhNrN5+8qwgcGFOYl+C0ERNgQA1rRh2qNdogF0edtNNZr87ZO26G7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TRj/gGeE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aH2jSVjj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6A0606A693
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6A0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRj/gGeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aH2jSVjj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z3GI925785
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=; b=TRj/gGeEveQdaxf1
	292czyGjbF2enLKthn44QzPnMm6z2glgYVZlCF9q32+Bco3cDeSsA3x9yaM8eU/Y
	WylagGuCjj27Tz4XWsbqmGKzXzsrtoaQl21yeS/VMaCPn8gE0vwb4UP1i95B10cX
	DHtJ59Ydt60KOjkQ+BLEELGob017NTbvxbQjfFfG7ajro+Yrihcpyf6NbUCgfO6S
	y6Ey2Cob/5jbjo0VWH9o/qXgYXE+Zzamybuu0+swhY++f+/w/QCNjLNo1vuJTwqK
	7PSoOJqeq0UppbSESkTr+LfeIVkd1UTlVveAE0Qo+9cN17bRaKWiSHmi+pr1SpCQ
	NwSToQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:15:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so6024973a91.2
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611325; x=1799216125; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=aH2jSVjj5CsNDNWBW3vXGGkE0ttPJ0UFfRwLYGTCt3eMCZkgaeyciGTm7QI3VFcsPJ
         B861WNG/eGbLWSmIOD6s1eBNTTwgr79nAYEUloSk8n+ax9ZtoM1Z4BGscmI1RKm0fbNb
         ey2qAwVPqdbOBUhzg0AbYb5LAgtOFue910IeKPGbsI+G3qrfRl+HhlXkJs3cRYk5Upnb
         seIKPQBORZ1YaNMx9KY1P+1J2BNa3ZfYyhYUhCiX5zPcpBedj5BJyp72Vj56eeuPxZ8T
         UtVlQfqPcccQmeKipekxfzWXlvt9re3GrYrTLAt1bbdqg4iQlB8qNb4R24dJEIDDiDj1
         xing==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611325; x=1799216125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2dOij809IxW7ftqFX97S57TaZv+s2twX333UwOWErE=;
        b=NjrW+uuqryLANlk306CVKqZSxcd4u4/DZOnsSWjA6QXXZZqMiE3fzP+7LWHvTT2E16
         OwVeGlTbBpYA0s0b3Ym1NSnnYvzt+OZX9ElYp+wnaWzFMKt+XJ1tCLx9JNdo60JL8bSN
         bMd9ZVv7D0Pe6SCcyGKixNJfKh0Fj6bQlfYbcHuViIqpoGV7I1xCQHpYAWFA6In2lN5/
         bRTE1xztb1NC3LRb1FhmP92AZeKpbP9xa0z8xrUdDcSO54cnbK9VwyABhsXr7U4M/HPs
         Zpa/dXxN8Lxv3VZY7R8LRwMyaeK9i6Df9xmlz6zcDGwGKwvJrmNF4/qx1QJfVRWBCh8D
         LDTQ==
X-Forwarded-Encrypted: i=1; AL+hErE9iRqfbO8dQgIj+c73q6kYSKJ+g0WnRsVGDi1uodNYpn0YaN59kLZahSkxsbm11edQsc5f6uGWEgMzEAwfZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwnh+70iwaiL7TkOb4Pm58YCVIsBb8ia9prnhBKiAnPqI2W+Vf
	Mc8MYH08Fxv/YzcqDTfChkELL4U37SpS9fVggGNKqyhxrn/Lz6uztGtr62majt2eC9z4w9KE/Dh
	30mBS+kbsQKqibAx1adh4thgiEDd92gTIiz3UnbDH5nshZFaGaSrd8x2DLu17Ud61V2gkCA==
X-Gm-Gg: AZFdTZeYTFK+ZjUHdNFe7stAb4VfMXhV55+fGHOw8GQwD5dRrAKsbZTU3gYzmagc9K4
	xHTJWpkEo3aoKIXI9xBPdkz2lHxZCH5cKytsKjAl7qMkf00S8CHs9x+p+JQkQRWG3OY5z95/HBX
	BezmW2oLa+kAKMN5FSZQwCfmloo107txhPVyl7WeVn4Zi9JTYVFxuNJHNgTz20bSbGPxTjItz87
	Y8rfA1play4ISXAwYHchmUIoeVbfRTYkBXbi8mHEL3eyUubmn1bAmY7bnxO72zivQn5PoY0mpJf
	jIyvsXmNWcewwFUwzQMYCxUmFUhaUbPkzpAtVPKSUsfBstWt+/IQyYbQga2de8h/9cpHHn/88Ho
	xgo5Lx444eEIL5pljnOFbjywfGXpKg2WCxsxXXKTKb6ezT552q+IhV/LWZyv/WvieT6ufqx1eSe
	Fwz/p/up/f2rAC6Uhih7A=
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18177008a91.9.1798611325331;
        Tue, 29 Dec 2026 22:15:25 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr18176974a91.9.1798611324807;
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:48 +0530
Subject: [PATCH v5 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=3977;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O9FZqj4a84klm1g9S/m5t7TszQ5ZIdTW2uOqb5/RiYg=;
 b=OghWXFsqzVokJv6ULmdyYosBKXDzNxCz+Xw60amruzZPi6cTeR2RtMqSyUuZDXeS3qqKM4Jq4
 zVB40xfwDcBDljF/cFgCR9svsVX+3FKh8SFIXGV82dgOc9lkrukJhSi
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4b+U9AN5WPaw
 llvEfVfPszVMbRrgvhri2qTZazglgVahZbM184cSpr3W7TqEJ2quWdJnnqDL60EKZfJGfFmD3JJ
 lp34Fo2ETDZl2Nnmyap2AO9+ALe/b0UF+Kb6Dnnr0+tccVVCNn1/4n/KOZrnhGgk/IsK3e6G5S3
 lKr5a2fUA+NkJic7kic8/QlmgmEnjsy5y9AdZ+IDq9au3BPwUPwGV/44ImTaWbO/xl/V25MLRM6
 r0B8gUREPMxyDGY+xSgTCqW+J8MonlBlOPTAGufelcOJDHbS34yX/X3UVzD6N4B/lplKWlZMuty
 /iMY/bhGTx7bmy1ZN+6BMVUfreV7TgvdgrbaGSYpHnbE3pXWWuam9DPq2j/F2K31PvF6qklpiaM
 nH7DSr/vO8Oz83C4+GkyUHWJWvsQ1S4POotnUzrxeByf4KfIuQJauIywcTy2P94vsBoEJFQKF5y
 BdMjQQ1Z+JwPvli3QOA==
X-Proofpoint-ORIG-GUID: bLjwhnuuNAfGfjVeEeAIGTu1Cf04wFSN
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a17e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qPt4B6ajvCSo5NWf_noA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7ZSMXNqxEvX4
 XaCHHfWr2kG3cFUiVu3dh0Ao0Bnm3fKK60j20SAa5qeIpun5/aux37e9BBFCZJ4Lxd3fbooyQNe
 KhTdxXef/nnQyQClQmG8pM0TDPZGz5E=
X-Proofpoint-GUID: bLjwhnuuNAfGfjVeEeAIGTu1Cf04wFSN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c     |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 49 ++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 55286ef2a8b1..527a73fb566a 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -708,6 +708,7 @@ static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
 	u32 session_id;
 	int ret;
 
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 	if (dcp_crtc_get_session(crtc, &session_id)) {
 		ret = dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
 						  HFI_MODE_DPMS_ON);
@@ -751,6 +752,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 
 	drm_crtc_vblank_off(crtc);
+	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index c33cb1e70828..9b976cfccffc 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -19,6 +19,7 @@
 #include "dcp_hfi.h"
 #include "dcp_hfi_priv.h"
 #include "dcp_drv.h"
+#include "dcp_crtc.h"
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
@@ -287,19 +288,67 @@ static void dcp_hfi_mark_pipe_caps_received(struct dcp_hfi_caps_cache *cache,
 		complete(&cache->pipe_done);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame;
+	u32 sequence_id;
+	u64 timestamp_ns;
+
+	if (!pkt_info->payload_ptr ||
+	    pkt_info->payload_size < sizeof(*frame)) {
+		dev_warn_ratelimited(hfi->dev,
+				     "dropping malformed frame event cmd=0x%x size=%u\n",
+				     pkt_info->cmd, pkt_info->payload_size);
+		return;
+	}
+
+	frame = pkt_info->payload_ptr;
+	sequence_id = frame->bufferflip_index;
+	timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+		       frame->timestamp_lo;
+	if (scan_start)
+		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
+						 pkt_info->id & 0xFFFF,
+						 sequence_id, timestamp_ns);
+	else
+		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
+						    pkt_info->id & 0xFFFF,
+						    sequence_id, timestamp_ns);
+}
+
 /* Route asynchronous events and capability packets before flag handling. */
 static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
 				   const struct hfi_packet_info *pkt_info)
 {
 	switch (pkt_info->cmd) {
 	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		const struct hfi_display_vsync_data *vsync;
+		u64 timestamp_ns;
+
+		if (!pkt_info->payload_ptr ||
+		    pkt_info->payload_size < sizeof(*vsync)) {
+			dev_warn_ratelimited(hfi->dev,
+					     "dropping malformed VSYNC payload size=%u\n",
+					     pkt_info->payload_size);
+			return true;
+		}
+
+		vsync = pkt_info->payload_ptr;
+		timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+			       vsync->timestamp_lo;
+		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
+				       timestamp_ns);
 		return true;
 	}
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, false);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:

-- 
2.43.0

