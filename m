Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611426;
	b=jaWp63gHAqiocdoFwdi0mK+soxZUskahLSYXXj5Fmxh7WY1BnCX1/Z3WVWhBeny8iT9j
	 mRrflyMjAWrYmxykM0XDyjF84HsrR9j68RqANY3SBfQT7qZ4c5Zyy3Z0UNaYvLQeYONPU
	 TBjA17ere8HJGtXOHoegQdTy7HxbHKvaDhi7ZAJuB9gEMxtTZHX+gClNBSaL5wsnhcGfZ
	 pmT4lJojLcp/regiR5SjnRzJFnxg+MyO4hEIWLLqCNwt5u0C96RtCmHDuw44fMXa+mQ8A
	 6IPvGGyHy4qM7qDep8aR4FkpxoqRtMmH1R/ZZl0grJDFn0zaVDu1np4B9wIrBJ/IVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=dA3HQNwsPYSrGpGBgiJOpPSVKwuilcbAH19c8Drq/qyEpLEc3wm3Wcc1hxWtQ3fT4yOi
	 9sze+Bw2b/p3FxYK4QelLKhdSbNwWl1xzVSP52nJcaT/1EiTRoQBsSjfCMQP1iXt1h8g2
	 +29emSioyWGDIF8VtTd1rJc/9clJwGQDulffFipene9lyIxpPhiq/kK+taO01f2HZ3OPa
	 XqxnAtFnVl2azc2UC6Zl0FLoZDWvyvjfvxMSromg1Wv5dbT0fp0A9AS1EiOyTQeWqOcgB
	 pXWV3M2Ei0u812ZKdEX8IleRz/8TtwUK3Qyu+7AmHcqK1109nx72TtpexCCGjk6P4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWBnuhZ9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4707B606A682
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4707B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWBnuhZ9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbCdi1552617
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1mmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso2567151a91.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=bWBnuhZ9NtjN2z+hPh0k+o8p3Te8QL8yqINMFiaQEWM+euT29gDjhTMeqT3OUi8M/D
         6RS9WoRXcKaGw72tyinPkVHrNqfzZK1mMpKWSyhIvR21TIN8G63PPe2RSRVcZPhocgbq
         YWjevcdKdbofS3Fs+sIdpM4pm35oXkeUVugLZ4gDqMZmujtexm/zS0GaKXfaBqzkDZnU
         AzqH1eCex7JMhd7229VywDCuhtmDF6iRd8S1PJ++7S4UI7clAmDuKGGJKniaRODfnAVn
         ShV0KP8+okkpEOs3dfnArPvJP7uiTSRg2ieGJaiJxu24NHh2L2dlP68qwbkQj+8K3UR+
         YB+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=TNplB0BH2Zb42A42bA4FT0cvgprX0WSzrLAeQz+gEdQyasgaw7/eyN2l5o4xILFFo+
         rzNyo+N2XytU1G+Fc22GUW4DtDF+9j2m1GluX/FjbkZTugNSiM+2roQL0Wx6tZI6cqD/
         k7gt3+MUgVz2vc8eJLe49qSb48aniUt76QH3ON5GHgEPRY0Yey734+kIUx2lxsKwwuSZ
         5pSWluk0OpMLFygSa8qE6ytJtp0X6ZmCumF4KPqtt/hmi7wjZRE6tPuEFxeBBcc5JCEe
         e6thDDerxoo6KkMbSIXZhzaRFQJFq2ujmQugeJGKR5z8Em+szBFsGGDxD7gNZMYTVVV+
         8WMQ==
X-Forwarded-Encrypted: i=1; AL+hErH36uyXyH0bbnWqHfPqSIb3WvvFKalAW0XZWTThN50KExPLXlOi8THi0aWnZYFDRww8wbDUldc9HX9/r4Z96A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRwzS1NAokYj4lrPUY7CdSm6PuRE4yq1gqUA6mpaO9nSjL4vB+
	2ky0CeX1+tEq58q+k+kwYYmAddQiwge0mAakzTz6vA7s0VNq65prSxWb5edjUp2kI0kxRugaXDN
	ThSVdbjy8aIqZvv+QuQS780FQbjms7VYkJMGFTw7p8cNdV7/SmJMVJkKI7ihQoh1J5QKPdg==
X-Gm-Gg: AZFdTZeC1tSJbr3MbypKSM8tH6Qe2SZvPoocYTxY0kUhLCdGk+tGdw3xABvaPp0Sn63
	Gyg2NaKjEKgjQwKjkB38uMp0yEwXGZS+ysLPfRiqYDw7UuhysFPtCSqDDtqDVJjw8FkbSxGw48Y
	WS11mGWH0T1VYcSFtM7JLQZ8pGtr6S9oYgZiPvak2NUzPj6DBWGKxaoUvlC3aW3WfJ303vgsvaJ
	em9L+sOXkW8zO9SfKY6cbnixqj5KJxAolG/ZbEQYWASHOu0CDw2KjnE0465S23QHrB4gEH85okB
	CPBYHaiVVS4HZfGKCvofJCy1upd4Ti7x5INB7XsmN7WKf/WrY2dPJgQx/4ZFzskFxaOmHas2cxI
	I1lvZg0v4aAqIIWx6Uk6j2yhd8PjwpeaQp1lrGcQoPIlq3CA5ljbfQUMVqJ6zEveEGg0PxgCCPO
	ms6ticjG2gw7jPNGR1+cU=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959864a91.1.1798611423882;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: YY5j-NiybNy_j_TQWkfCo1q6JeLFM7px
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3XqLWrETE/3J
 OuyQLb3kfDTg4TXuyXpQU+CAS0SKPUmVgOOc13DTo6UUzl6idGGNHdWr8pLGJhnznaPpCSHeTKq
 1sBgWUqettRCJtsaRWiBLGBuXD9zif8=
X-Proofpoint-ORIG-GUID: YY5j-NiybNy_j_TQWkfCo1q6JeLFM7px
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX54n94o11JzII
 SOkVCMP9hNY4eKmnz3NU+c5I7aWzzXPG/ChmmryOyDPN85l1VVhxnpBIg+VAzYH5DyhU4GzZHDy
 byRjM4lVUhZpBUnGg8LgFEYwaOeuvV8cbkYczDEECQVsNC3u34KJffPpPlQGIkoplMFd5XCTee+
 7HCY8TauQtzKnAfTq4PoICuShTD/XtSwFJX0xDI1LK4oyQR0H4Wx/apF2BN18CIaOfXuv//KYg1
 MNemgz5m6kH5J0d2p1mwP/I+slkgNymP4RUpZFOsaj6J8fOUQ1IcSBMZ0Gp1bp3uYft5zX+S+6L
 agdf9xqz+QDGFtCCF4qEI5zDlmebhCWlfyOV9LiR07vt31ucq3bhCBViRYjMrGyXQ4Td+GLHGwQ
 uUXXKnzJfPjlkPBFNYZN3L0Yf5RJMpZrKe4OTpvqJpDDOwxRU8AQOPLqhPT+KMRz/Stc+TFZGxR
 ftzLSELW7DRGDcqIv9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

