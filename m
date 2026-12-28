Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455645;
	b=I7Lr9Vq4+8kotTsX8qXh+gOOWtwIK+v6R3np/H3WaY1PfykFGg4y5B+1fx2AS8TQ9FGk
	 TkOMyDw4pxz2adhQ6qb3bLQqcv6yc3cJbkpC+MRjtALl2RNNrxpGS1UJcVod8lseeSFMK
	 Me+yGbMLyspeFYAxS8PjrzQtNbIF2/DUwX1j1UawKhXuy3LFDD4PBnW1OXFOe1loNQBgT
	 +cnx0qstsqcE+wxlHCzWtNM+2PJYwvKDdEDiEweGLsP0AaDyf7XBRKavnAdgHbGaeHdWG
	 vMU/7VF4UjayUv2IBdO62YQlUCvvlm0r1DAqEIJU9Qr7Q/RfASO5HW4mBcK4d90S/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=lu+8HMKw2LQibvAKyXSGQRlT8G2NA6v/Qs32A9oWBA+8bnLtVkai6b1h8dRO7P/5eYR+
	 1o3fet23tY1LtXWvxqEnColrG0Ohv5z0Avw6VFaZbL24Mq4VfC6T1tpzqBCdHvo5A+hv8
	 fTAkKVgm68Pn9PQz5pEfz9Y3rv2cE+tsfwicvOpKurFBJl0zip7Q6xghhrEeg4kxmGHO4
	 fyKXGk8lhbqupmgdyQqN4agrrVWkIdPiRdhKohzxRSHYK5bO92xM9zRL+ySCMCfKnZdWP
	 7hepvhsrKt7wHRiV5gesEfmHmSEBub+CqKSrGBDjfKyud3HAsSSl//P7Jf2wl5MTS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6hlvSWQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E73606A684
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E73606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6hlvSWQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p8X51537809
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vtv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:00:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71b09ea9eso80943625ad.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455644; x=1799060444; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=F6hlvSWQAjKt2mpqPCoWumpm2OvnonneO8lzv95tfelpTRXt9LFDhLaJNMqMhzB7ag
         LaEG+RBR6zLEbLdPOcuWlTYTzvhcZCXHcZSY9bVOvH+PfeRFq06NF0UKA4Y4tq8MpwNX
         nUcSX278UD7theM2Tso0fFVJ86lr953P62tHQTAIODr/Y3PZfUWJ+QA0juu6X99PPbrW
         aCO4eIvdKxYZxpeelKcTEVsddQyiwr1sV1E69rRUJRoTo5M+69og66aepLNekaA5bKSj
         1N2Olmmqjnwcws80LvXzg4XF+WBC98LK6jF97OJV4ZArGVVJ/zSjdVlqeyp8Zc1mf30X
         bE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455644; x=1799060444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=lca8GhYsnrWOH+1RE2fKIudo7y78JevFbZo2kbI/1UpJ3cdGYbVZci4Z+iolWq4+DS
         rprmTBg72Bzxj5bSJxxRvrQOyOqDDuGTNePbUKd+0HoN0U4TxCeXF4688OeVGItoxahR
         3OXGp2kM4XRkAnxOQSyR5nefFJXYtWOw1tt523NF6iQnlPcZX2HGfe7CfejQNQat88+o
         7QbrZ13qT/2i6XAmAMNZRLl9EeqhFI/nf99UvJiQOObt9i5/ggZPZOGYTmcfQqQXDPVa
         kOUA8dFwcR6R3cbMLQs2OV5Ch8ZFBjK267JrB2Hq6wlcb8aFZOlOyeFRU6/gUc9MSfPV
         MGUg==
X-Forwarded-Encrypted: i=1; AL+hErENwToAdpimK25z3jARUok6jl9o7jJ9euJZmXJ5W6rrfR+5EpSIMHGlqpUAtVFMtXFWmVVDDD09u7x15/KACQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB2g2Gvyj72MyJ5zm4kCz+IJGWroyh6bPUyoHQhGivW5126g4v
	eWxwvBW29X0i2BL9EvRcjbaEwXZkiRI9lkJzqHuxFXdG38S0/4JUaHt9W6HuOtEDFVXXL5qLH6l
	LdV00gZ/095fD4fxpJ0OkEQ23QzoAVof8QaFHEmZgTGsQ83SKZm1OR+bYq6kmA3zz3FncRQ==
X-Gm-Gg: AZFdTZeFRHCQdro0wqLy1oxKweelULnK5Itr9FaUnKRLlJQNDlbavhGSxfcuaU4nhgH
	IMS8l2g227fmuJR4PiLI4rfXKutcRx4mPDUSU6mnmKUcicKONfO7K71SDcLSdBBTGljykDgqFyN
	3CfQhQBMYkUmvkzTiYP5SHGkEamd9OnEJCbj+2oxljXP4fbVgiUx6wRv99kamG2+uUh66iUr/Ka
	dbwbWnny6os57mo9o1+IuM2H8oRCnpqmP8U3Ma4HWWNCUVc6760/4f8UQOntO+uUyND93eA4seu
	L+Xwx0WhMZIsDCFO9AP04hFBVUUVLvNqSS5dQi5i3XRme5VK9PFvPdcPrTR68KincYPQurC2+1d
	cjN9UX6FZHR2Ycnk4JBS0B9uXM802e6H78HZ7ZIzkw4zCYKzfeO2DRhspBwHpxD6lQIMuXMbIfp
	iv+c6OWYIE4oIy7BD6
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164922545ad.4.1798455643687;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b32415c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 1212WPtG_9twKkdX0HZj6sxraLgi6yDw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5w5/ZsZzU5KO
 KxZ10d9aHblsIVSLLawMKsbF5Zkd+8/rynGzXBYhP3Lxxbx+OHe6CYINEyTLAVinXKVqf1uWepE
 2G2hpxKWMMcFymtYg9KCAiQnyxvJYx4v4Fg4ZPzbN/Ap1R/5/kVzMcDF01G25tws6V7tGveGuQf
 ZOBrfXUdJAupa/6O9iOu7wv0GMF9WOjeDTe0KqgOoRPmlNG6B8FP5PjiAwRxY6KcVca3PFG4229
 KuZqK029C6E9zS+f5/AIPxnzvAre1Zgw1f8+a/W3U5aa8pnu1z+IX4+v7mRpdcsaPYNAvyC0CUC
 nC+DKJNB/VOV8ecvJIS3cOnq3mWCIXLIBXr2htzVABRnvg7KYsgnYN6uf+5uwyF5avtOW2iqqvl
 X5iqZiKfkJ0fx12P29WURiVBrc/25xRz9DsDe4Jb8nikcXqlNbwF4K8n2u66w4fXkW8s7ehuYns
 KFTpj8tpWL8+5VrU3xw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX6Y/AhP1AzyWP
 oc6ise090ZaoBp0DthrSeffU4twRRQerx5/UQcBCTIaNN2YCR6zhjrrmPeBGKXZVjTGu+lIvIyN
 usgg9lY89uYZ8TYvPbyOmmszA3cq2zE=
X-Proofpoint-GUID: 1212WPtG_9twKkdX0HZj6sxraLgi6yDw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
