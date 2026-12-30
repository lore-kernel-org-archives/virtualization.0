Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611437;
	b=IBpBf6Wp2YOP7N4r8qbgpYkA/rRYuy90svLxLXyD5ZrxFbsNjc83YkhlOQdfMukoufjq
	 CN1gLPM9KHgNVFcIXd6LoAWefxeh7fP0g3O0Lzp4o5+IfZHmMTjBul5EnmzDRdiT72Yxe
	 KbO/1eWl7TvkNcQhtRM591s67d/CofDBaYF62NH/YjZYmdbG3Psg26YfccPR2BmGmDgre
	 QpNnXmPR5kJij2o2PEDngZf04Iv2+cyLqbv6EC+rWp/LABdsDlELKPv7SNR1ZhBeqMXxy
	 XTfKEkSrqrHAQ06SRolsezXLQhtTByUX3YECmJngdkIWhXdhYmX6rwM/9J+rtYDptbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=vBtQ7dZ1Q1nwBtlrEFz+O7RzmAN9P/s5VGcM54i3wG7mYZH7DIsxCX+ZPCODv2vsgjLd
	 55Ou9Dq3iqY53l3AR4g5yJZJumwMxLC2XNe0DOUg86gYxHLj2jje+9oFw43erzXHMJaeh
	 2zRNkk1J9/jzDa96LzSqD3qwYpFv96H8DcImpFohiIhXQoLO/qKGahX00MY2Qpv+0+HTc
	 oDkBtfI9L0U2P+De9dhpZwEu0B5IwFJVHXoWx+RxlAdf45Ia7onl0cTiKpcLo3ZjTFZOV
	 SpcookWFe0Mmj4K4hkgT93iHFzyzTZYDlSHfmufwdXki3BX8wg4pECRYKOxyIxI61Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On5alOIf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAD1606A689
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAD1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=On5alOIf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcAa81140579
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbjcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7285067a91.2
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=On5alOIfP6whnCWH9AKlTiaJpVtpIW0Znl7xEAk3d0X4Vv+xZQpGdEyjcWrMp5JIUE
         AyO1k1eP+COU0BL46dT6C+ZqlNscQfzm/hL+OR8dnOk2D/uzN3evSZpTAAS02UtFchUs
         twZhAzjBnuChdx/kkFSMoiqEgrzplePLhVixGeb6g6e8TQV8jJiwYqbdbMfo2QTD9qaz
         DaHudRkm2x0u0COtHuPVeNRQQwAKyQ1zRI6NCq+PEA2dd6jfme2e2ihnMDxDtVeWf23D
         yf7TmR4Dct9AwjvxXJxt6mI0livCnq9XdLU+Yjst6MTLjKKbl1DxeTh08lMxb1q302En
         AsKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=Nbulv/AKOWJUL7yDwIcx2f63tIHOz/AKcmnT2jje69eVX7Xtv4SmoqrXEm6Cx0t1Xv
         xWcvyfKiL87An1sGN54a0DkPj2PuqKph9va88B7wmszQFHRBrxrjAGHqIIUkUUu6s8/y
         DwT54PJ41S7ZDwRYcslA0WLXLVcYXWxoqws2ERS0KeHpG9cGTFe0SoprMBsWib+EvNod
         Kv6NTh+uXSl8Hdl4k9RW2i0uRkq327Kt6ASVHbW+s3spp6s+1+QRThNeqyOR/ZNyh4ht
         XdlVULhHXcP5WvpKDY2CR5iCv1O53RMFdTJJ21oeaIcVsrq/TFMmYrEzzB57yqVm/mxk
         RT7g==
X-Forwarded-Encrypted: i=1; AL+hErGtOyMdO468GR+0m7In14P++b/0nndfTl7qfXoNbPo7zitCfEp+g8BopL/0Eq0Oh5FVOTqbs0n1GCF3qmAy8Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFP3DekMI7uek6//ixP9wUWUhdcp4ZuSThs+80H2vryPIJqwIRW
	q//lF6QiMHk1XA2v+f8IMedlojr791IMfsXeXj+p2hK5T4MkFxGsh5BtQouNE6hgsj228g6BQyl
	tBGlXBmeO1Yx932mAJ8rt0TXavKQokhy2QAatx5Jy0C6bEfsSi6oXTK+u3jokDomb6VCpJw==
X-Gm-Gg: AZFdTZfBp4ioh8dh9Ad0yRIJcWOLCL1H+bP5CLWuFI2cwsWUPjtQb9Oy/2ZOLkdK2Ds
	QXFqtvHpF0OHFWUyoIfcsTF5ZvnAmvvAPbvqMP3SZd42zeqCG56M+Qx+TmGDj7OuUfM/aHI7ExG
	bf38YFVEXimI9v6ojuayO83bm6mCSx6mpdTWe3wUK4RALSKaON85Z/BX32pR6j5yrlq+xfUEqsp
	HztuhVTanKk/Esb5TFAu8D2ejlYwrCIJkpb4z0idDbiH46FZKtKdX7imn43y3KiUh5Zhv4/brQV
	S0HUOgBX5UOS4L0iPVDtsMrnzfycL+7PVwt9PTcP1NsiiD7vdwhJNbCwiNerA4i7u/CI/Z7wT/R
	p2T3IVafRZLBOZv4B1//AGthQK7BmThlkb3xAzw/2IA9MYvmDa2/PzZ3binAMiXT17GAZmY4t65
	tpibfBbQsvO2NExROoETY=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283299a91.24.1798611434618;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: Jd3-kF-Acnw3JtQ5uhWH17pumaSsNgDi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3nSXzsi3Wua/
 x6ZI6dWUoRVWbCkhOy8anV/nlAU3/KcMZuWnTvhG2rhT78KJ87c336ebXs1KIWJVfBB8RMkyv9I
 mCNESmkML7PqalrRtitxss0i2WTvPiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4KCtU839EyR+
 uZkipTqWBgK872mR0a0z5VbO5+jPRlLjnMNVy9PI7ac0R4HsAziaI4JOt9z9bP2GbZdFmgTyAjC
 vDZNZcKcNOx5osr4QJkbqq3Kzc/b1Y+0fdu+oSMFf0pG+BoqPLVOnpBDnWDGGiIjI6NpbPahCL0
 PIgAaYTKi9OGRMNNl8v7ytk6Vr7JHB3UU7MqmbhawJGf+9BVt/3ADCkUML65MrX/tXLDxUazOfw
 O3BHdYkNmRHrzKGLPMl6K6sDgmx/6Ve2v1ilFJH7EkA9Zcb0zu1/p+HHNa6YV5tyfGMUp5ZOixp
 OAFByr+NrVtP1ujLO3kC8w+aWYD6N+zH3fEIviNyueUQ0Nk1JhFY0jy/8kZYI411iviA6gaNmyL
 Ncalg12aRdh99hmcqnG2T8QdSH5CDSQwYKz/Ru5m1iNI2ahKlaFnPFZxZY4jq1jrcRT9jmHXDtQ
 hvRSgAfsWvyL0bYROvQ==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a1eb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Jd3-kF-Acnw3JtQ5uhWH17pumaSsNgDi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

