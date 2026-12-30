Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611186;
	b=aFgLhpcWNu+SdnSDlScGkhvdeIifw096h6mqUPv8WOe5XwGAx9wksmnQcgP7dULco++p
	 KPTGb/ZnWWOEB/5WqJs+Q55PI4Y3ejgIjpVdb4/uIeMhXBMYABU5ZnZry6gFJxOn5kxxo
	 k8FUgxfyIsp2Nz7C/V5W70Rvg2Il3+2gYBCrtW/dstYZKlY6kAahIc0ynZSbROX5qI0ZX
	 v+Ev/+5PTqOI1Oq8Q7gdso6OVTQHJ9O8ESe+lzvyArmRzvWkIDlR/8y5WeHnR5smx2yDN
	 yDV5k5bmqPC3hzMl/C3iLYqp4r+iYLERdVAibVpd7eXFQzOSXeWn1bIDlaaZ4H4aQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=YfUEwfKivC4jUexIb4WnsuhSJUeGVMOPz9kwY1AabkT+4r400CNOmtWBaAcEMLqoxDqN
	 6VdGbUbfmT0veQ0Sq2IHW34KYgr/m/RL4QIit5fl2Paj1UIed1MKiG/Mq7nLi3H8CO2CC
	 iVpcRSmLW+JXcihPLESD5IPhceSuV7ali4dGtdo82Dfacg58MXFe8dywMcncFcMFMS3m5
	 N6EyICwmtXybsosatlk7slZrqmOwfZev+NRPPPRAp707R4cKStOWgJ3mVqqRSjQDvkqle
	 9ieSj+bto7D8nZfnORRuD1J2iSanGfIdCI1UWnCHMX2Cl8EH8554r6315/HD/9ynAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1ZCesQN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9084606A685
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9084606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWfjRtS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1ZCesQN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbT433092522
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=iWfjRtS62+ei1Y92
	PBFsxncUj8YsOrTmnjFrajnRxVHtEOPgBDhpUbKobdPYjTjYjp9t5JxXwgFZZ18M
	UzOHhB7kc7Nmyu09dPQXV+U0TdjvaeBeARVszlJdGzCev4yyNnEtfclsvpVr0Rj8
	B6vK4805xKFwJY01Vjw8/BY8LFncdWl6RiIUVcWV5vhBBVpXZaIOtDQO4nKYSzfB
	p7skjF8mQgQ7iFZQcy0jryvA+b9bupxi2mMH93tFmIwSDVcsHh6bQ4311w2TWMw/
	DK/M/5TCuVnxgFty5kIxST31mYFbWz3KcF+KIOXHlP1NM7eiKPxxTMZZKoLB1YsK
	KtwzCw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh8rh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:13:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4842307a91.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611184; x=1799215984; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=L1ZCesQNd6H5YM35Lb+4I0WyqQrAmIKUMnL/61qFYVB2ua+FrjJkurU6fa6ub0nghm
         xjDDsuzC9WqGT7HLyNftCOak6EoQtM5USZyIJ/nT7GmXfScT0EbIG5OptJOX/aQSDxVF
         66VDzsFNPNEddzIcARxgKhe9C7IKo+YtJA5rgauPhN/TaXyrs4w12HlYH4djugE6NUio
         Q1uKPRnbkjakM+bw6sf3hBDqs0J6PC8aeoJCQr19AMvMD58De6iFSK2LYcklbNZRQDSn
         qJDrYg36LuFG+kya6ZZbd/VEQs788tfEG/w3rF51hSWx15m4q+AgDrTQZ+KtcTAM0hrP
         e2/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611184; x=1799215984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=NoFQGX2JhXwmmAfJMQkPVi90pBLpvXe+3MNXplvzxHNYi0ICbtR6IZaoCuIEgYl+xG
         hiaW1FVVhqmu2Yvca+0/UrtqOE3HgKTDjMPIsMIwXsCVL9CqHhkx+XtHA0INvxupkExi
         g28800RoBQxR+KLCnMG8rWIDRcsJW/x2jdbZ0NHrAE5t1DGRX+3Bq/mRSD+uQ1oOp44E
         DNEd+I1FwhhgXD83Ta9jctsI3jvAW8N93X454aRWnmH5eetMhEjSljbxULnJb0CKIj5l
         NxRLdj9uvz2pgtifZHzAOOkNNze5HH6HkWWtXIHjh4IC4EgCUXaoGkrEbx7GPCd4lG7B
         6H+A==
X-Forwarded-Encrypted: i=1; AL+hErH+kDEQx7+NMNrXDIFaqMFTWu+yc6rWM7kP6Ht0OWjlAsWTsBMEV/95QsbsilzmcpY4pxpjSF6JqWPwFCvWFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7Z1jNDHGzBqC0TvJW8lDN8hKTM4bTd4awb2GL3gtS+qdiw9xO
	OKDoMS+L18K6quTbY6+9ozQaHnyPb3AriFyPxEneJiW9vNz7bGrj19TGeOqyV4P7D2I4/F68NZL
	dihilP5NucmLNLIS2cGwFe38zEI1pfrdsDaWB4vMwcC4qvHwDSL7LpDd7PRnnQnJRVAh0jw==
X-Gm-Gg: AZFdTZftYUoIBWTn5SQTxgV2KlnoEqycxxYiy869eJVDTdUjYBVs3fTUp+bjJC3Ah9R
	nP8TkLaDLXllzdoSNCgwCaqy3wE+zsX2ZnXvAnjd5VL0TFmEWir2Pe6BhitE0fXuNk2btPqeZNt
	vWOozP7mkfOHn0ikGvwn6uVjYUYClzO8yPlziezR6ePWF+LnB/JhbPwDhObdoJX1sXYLWOWI4Zg
	RoXj+DJToVIjDiAJ6W57EULbbKSgyJyTrzxMl/FW3SWgSLn73nTy/culu6cPcdzVmC4nutsTSPp
	KF2LAh7nWbGW0z8GcJiBPchloOQwYBjPToriX0vEUZOHTvsMwbw1/XO/6+24aJyptk87+E4ffCS
	8SHOy0/w++Lb7OO88IgTIPDbQ4XVWMzYw/8oyLE0NnKkoKpJF2jCW5OkTQb7I+UhBu3prGhHNL4
	jmHTPixjsIvhh/OVJkY5Y=
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315651a91.54.1798611183513;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
X-Received: by 2002:a17:90a:1657:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bc2105459emr10315621a91.54.1798611183017;
        Tue, 29 Dec 2026 22:13:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:02 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:35 +0530
Subject: [PATCH v5 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=SwmsF1yrQlQh1psOqDsZvkhUx19/jPxadq+uN+ggJ/bG1ejRFwpRfrT5TydfWX4+ndILRzCZn
 0EztJ+axu1hDlty9hgXzgJVdVaQSbXH8qU3AGp9f4ct3AX2Zy1qr+S1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: gZVpInmS4XOU6U6PQ8yK7GB1qPN2_fwQ
X-Proofpoint-ORIG-GUID: gZVpInmS4XOU6U6PQ8yK7GB1qPN2_fwQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4wBTmhJ/YRDG
 CIY5WGVACmByfzybwZyau3FyXAeBnaPAvM7dOPPCZ5HzBr2q6T65ja3omUpFzmbeR2hLnd+t0JK
 8HskL00W8ML56E1tGKBU90AOcpAffj0=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a0f0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX8kSB6Ry2B3AE
 Iuc9IHe9LfJB9MMl3d7stGCie5bhD9P0/Oqh977MeW+nODWcpVMF5N6aW/GoNbxl3w+zaswGjuu
 Dn76PcYzxO7ilPS8TS84MUK2wYPRYzizgBZRbxc/VUln5skvrVHbSWhcpYDt4CcyQjjAnePkpRS
 iBR0msViJw6GwIytd558Vc/HpZn31TGmFoSnFVQ+Ri17H8QoIbG1fUUWJQxI3zCZADWa40KgfPH
 +WFv4XUmmdsFWk3KNFxz0sPz65p0jrRAj0Bxb56aVB6vXADb+qrFSNl793dR1ObO445pWzAZG2w
 JvSwoMYBzZ5CIowI40Y5nPRtBBr4yLERom6gaCsLZNuCEpJq4hWYy5Lf6VswSU8FpOeGe8WRt17
 a2MCLbpTMhEACwP7jU0pZgIvVWgx6bcoV6pfNOJLoNn0Kg0r3ppO/MWtAP//Ej1qXI7Rl0hp5VS
 UCHcxk9RwAll1/62/0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

