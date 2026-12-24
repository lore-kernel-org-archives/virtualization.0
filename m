Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106140;
	b=ccgBavQb64x81/86tMLatzGfRatexhTPKGzYWxvUBM01LejPxeYya/azFCsPwR7SATfm
	 8oSNNrNYSkTQ+/u1ckBE9DvRwGMC6VUPKCP3SLD+c+p/1DiQSOLIObot9nK/Ddioyz4Fj
	 HueqX0mLRvRFFxBnLaN45rT6TQqtF1cwyYRJG88ckxaU0LvYIfutkIH5UWKgn0F1nWrxD
	 bqABVFkgxNaawa4jpX4OZt9HjgT/5K/WLLUZpFzJ/STTVyx4tD1xMKEop7x0w0tIbJ9Or
	 IQV1ZL8z4oTrv2u0oacVBA2GXsow96ZMcQK2a0twj/TttzfT6b09VVXwUyXdusKMHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=TR/D0CQch6qpa3dc08jjIrv/uYsLzxda/RJdVXO3N+e2KvdvAOfId/s4N1J5jXv7MiWf
	 csXRRFpyczFPYLwoGH6pEXuyGiYduBJuyeP4/kzBnYzW/oJwL7AvIlJLoVNgWFKlyu3Bb
	 SlGMlgH1zT2zFM/XBThh9KksxepwBju8d0VHn31BS7bVKbEP1a7WpzjX48sb1ksyi5ZYY
	 V6F1+8QaO6xOgCRscq4H0HNy6lgwRV5xDvzTaeSNt0F/gFvD+Al3cKareWUn+R/Kj1USA
	 ylocaqlrp0Yrm2R7qnuNQ+dHbeSZRjvoifXWhpduv2XNRt33atN2yB6rsFHES/WJdOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWetmkn5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724AC606A324
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724AC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWetmkn5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Ol31222226
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 09:55:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk5u6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f51aeea895so37517635ad.3
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=HWetmkn5TrTgQIX8MP5NpRVq16qdA1JjSABt9eiFeOQkgKHd/INoOlEzpo1lWq6Chb
         nwFJ1N4nNBCVanZ5NjdBh48aP/AGnLaBRSdAPZu12FjvQ6Fltke/+zgSNYMnnRL+h/C3
         KBYMj6sDqcpFCopb5GFO6qQQW8+Fho1/Gx213uXYFUh+hD6TRb1jjIZOhDStSEuSFrjT
         MDsqnDBJ+FMsLjCyt77Vlmq9pg88wIbZP4W4wJSqzvHLONzkXHXkKANtk+sfoETIbISG
         90YnxQFYjjiNzZwoRA+VyOQx5f3kH6Jdcnn+7Zv78e0jJjnxsTt8ghy9k6vm1pv2139X
         Ho+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=k+D8HNrHLQKt48qr+npYm+poOscBVaTVTtWbB57fQqMynIt5F75KR1HulpSVsuQUln
         XFxCYu9Hy6PUlE9BIK7jt/pPPzByvmowkCoY4v6aerFcsS3VeGo5koX4U4M62aoklJXp
         331UHmeWmgsxJD1mpr6HSsVs/Y9tLMSNnMTRLW+uyCz1GTt9WgGfujq2kfeWij/rpQ+p
         VQ2mApsiwjcW521LhZJBXgR413FmNfSLkk9q6/ISIYKybRrx0SnC3hjn/NY/LY9qI1RH
         P2m+ZDxq4qZ89KSNuU4hSwwsckN2n+kVj+wfBDEpntRpR8gam2o4X/eSGtwAsc7y2QbW
         h30w==
X-Forwarded-Encrypted: i=1; AL+hErEtKOI77L4kpXdLqsa3Dt/hiELlDxmRD1cyg1LMOX5zDXmE2SYW283aPGzOyFAQF9Bd2BC0rLw+/DwjbHUJug==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDwIF6SqlJDc386aZySk6u7VgbENzmO4MLD8PZpAvTkneDnpPg
	KGH7uoThMfNlZTSPPqtAQJtQte+iRVNxNNoK0GHx+2uJpo21fvAxa1U8UB/MwoQkfWjB2qaxVrs
	hUSkTR8O9NxtnhNXu2ss/Jrptd0djRLEukmx7M41onQ+GHIlB+pjxJrS9HM1UIZFTnoVMmg==
X-Gm-Gg: AZFdTZeywo7bHVspLv+cJCJo1duQqQ5gW5XwvZrO4aXHbUkw+JuY9WdiBDuw0vIl2/S
	g5LTX+239fhhvk8cJeG+MH7wtyNVWACP656yp8RclPDjlcNfW63A9IowQE6+citYtaP7lqO/GVV
	0+6yklSawjvBniU+7oapEs2RhWgQmdM57HuWVLdvzF7i5wrbtumCF0DqBHEsYfsdh+Cx4jkK+Bd
	zb/FtUj2NuEd5pWJrA4NwDb3Dgk2NnZCIZ3JvyKgyvazfokqjtcIXXa+fkG4YLMrIPEwUyvsX4d
	+sjUfzcYGxtaC1pxDJacLl7ERp3CA7as9LMVgx1K28fGWDwRylUoZGMb/8mAdiqhVftiFTFz9HV
	O6mWrpSTxtZBKqGft2mIwpfS8bbwTml24N/+0gCvAmuFOZrpmdVg/+LXa9Z8TTknfCCdb1qW4eX
	HKiilOYRvw2MtlioGCpmw=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283429a91.49.1798106138731;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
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
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1qH8knPbeDP89ZNZBaqqOspi9z-lNl9p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfXy/Xgeo9COPzW
 2e9vgfihQISI5221ShQ3cYVKrEcm50+V7dp3Hw/C6v4NATZqXgiFpWwpp7xosxg6qe16dtc8rm+
 iySjLPn9P5ocWXOTv60h72hp/5kPmrFL6nLdsgfQ5E+3aguf52+JfYaG6sJ3ThUt0+swnObsi2C
 7Bz2u8sqRgVNMm8kNGY51MyjFiYJJQN5JsvkjeMX/jvf/8LDbbH5cgR6VUnyY8gN3inQ7U9WH+I
 QM4PdSa1Z149HhCKiCRuJ2Lxbi7PI61fKQmH/LOAJiYc56m5ylOi2B/vmDLpZ+21tHnuJIbqFCJ
 GD9jaOA8kXJilQdtlj5I286kVlq+uur6kJORN1tMHeFRDUJOYYyUM/bxTbHeobAoNSkNvPnO3du
 6Wu4/EXSUAc4sBP+ratWzhISy37gC/s0Ij/Kxx5dAaJWV6xH6EmBxXp/xuA/S5hy8IyVO6BGe6t
 71JkqoRi0dhXVvWo6Qw==
X-Proofpoint-ORIG-GUID: 1qH8knPbeDP89ZNZBaqqOspi9z-lNl9p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX8IsSiPjZ3mAL
 7jG0cV1IVFBBiE79VGJ6LnerzF9s786l+MzIQFaVqf7Idw1fh95PWemmPmTp5mgDUZpkpkGhzPj
 WCYp1GO1PNW2Wsxn3Fy2/saOMeR7aHw=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
