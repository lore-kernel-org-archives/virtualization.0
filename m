Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112948;
	b=znhCzKLOylT8TulMSwwQ2KdcgkHa0UEp3t5S9jWlqr5+Dkn3oEMXM9wNTzAYQ4Oy6AL5
	 8MI46+na7vpI2hka1RBoZ6AuFbNhl+5sQRVTwZqixjGZI2G1bYC6J1P5Zn0Y7/UeNsS1Z
	 t4cDiC+kd5waCxBFvstvvGmjqTCE3CxGaLir8MVJ+iGAwdwZK3x7Tp9/kvEE2OA2AtwRf
	 ROQ5VzZjd56ZvhN6OR/TqDTp9avCzTvLo1HN821eDQT1RMkrrTW0rOnFnT7ihqlgXefQy
	 l1y5v/hGgKA71KeYas+BWnU1E6xXO2fZcgyhLo9KGExuZQ2xoAZIUG/sW+MmqI/9BqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
	b=TSUxqYhrwmmOq3gWdragYB1ruMKyQ+rDL8WOJ9fpXP4hqW77nGl/imdPBcsN76NWhdGk
	 ohOYI87Tb19V3g+aSU6IHL32eqDzXJJkLzUPwE7A3UQver0qX14JCjZbglEDe9TjTx4AV
	 uERQxH+mKbOg0pfpfLjUia5csXPE8YDOIkG3gifKov+dCc3w8gOSwIKpga1jTKXfZYsLU
	 MMUmZes/ld0NWQf4DQElfCEcS+nPigDhYLgQwz+HsU7NqKrgSlqQk79SdKwsrU/TG+cod
	 oIqmpmVxr9xCDu+jQeaHZhfTzo2HXciluqZQp9hY1VkQKhCCZECJnN0BTymKzlWDsoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c48ke/54";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyqo+J+7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BA0606A333
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c48ke/54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyqo+J+7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93LIK1000129
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=; b=c48ke/54iLP5aE7k
	LYkfC6U7lHvJjCB3VeC/fYts7PMZVVlz3C8de6OrwngayU/Mlad4bXsRcT8bFh1h
	FdLLoP/P0krMd6AuQWeHunu4UBpqFkcT3gBo44pBvxrhB1lhY8qLHhHi4fvEHlUT
	FfEuBC7JtNkJ9fmgDDFVjsg8cSI+mjLhrW2DghL0Rd4hvpOb+tsY8rOosPj2lJvF
	do1GJL8VBCFCNZCnfaHBGyG2bIwhtQDNrocn5qM2ubiYAhzg+J7er93GMsDe743F
	1ALGO2ZQShRh1JQp0mr5GIk+aLfa5f1sqmDexY2vDXUG9HcG6tiQBBHJbxdZd9sO
	D9efUw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtmx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:49:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so8652649eec.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 03:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112945; x=1798717745; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
        b=gyqo+J+7ghNV5crmyJultB51hHTz04nOQmHjQnDdG+wpYtf+7nw/+0x7ma5Ud8cikw
         v+AO+qi04Ms1ki0WbHv+02CXSgXrloI7x6m7I5fdlqgMYV5w3m+Vv/iyn+qw215Xv8G7
         T/yp5Ys13Tgj6Ui4XPNnDzUb/mh9NbxEygegYQ9AUGfkwSoNk9vmabfE7WPAlvMLb2VR
         0vsFmmiDZvhS1vuWPLN5mlLeVrNP2wosoNePku+q+ff1yco5xkufWgueAcU9aKQS9jh0
         pEs4Pli9nxdNj9Kc0TVUN2O85VzfFl5ww0Kb8m+7o/iqODxQwGr252NjP9+E46Vkl7n1
         71qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112945; x=1798717745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
        b=C9/dYybrdRytzmU3QWKnA0nT4/FdN7BG54FQmbHTYqOQ54jbpNPytE6gDmzLcw3YSs
         7B1CQoK26ZqTBtLUmC1pM63K9hIqv8a2PKZMUL7ImLmE5C9fss7MhFcgK5UmPnqKxFfZ
         GcQHpBgwnEeosmFymdvEqw7iaqioAXL6CcBevQifFWUCrnRUqipibP50c5kxXtj4uade
         VTwKvA04jNZZLW4IdU8FPCfgSY3auXkt8Ag0qsAkyb+1rIMq12V2FtOw3Qb7QR6+JtBg
         DteL/kX61Ki5k6LCQqMdKL8JUZDKEQorox9KSLLzpjJ7+ZyINwsveFmuUdTaV2XWkpOG
         KbpA==
X-Forwarded-Encrypted: i=1; AL+hErHbpoB75NhWHFG41r2VPeOj/2KwgxmMvbFCxr/8OjCiOqQatlkJZLylnlc+P0nNPZoviYOy80SfL8t3pHj0Qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5uWL7YaCvVxeG+zFhivkcerLITfrhnY7PjqjSJEZh3o27IcuA
	5SB8Qjgbyo4QDpkLuh3nQDyDlKslFo0dYgasbY3gr1CkehhHxgh0m23pumrwIOsIgl06HTyrwD7
	gPazaTzO2PHKHZZ6BxhE24sqAY6rMM7L84zpKcxGFw6HLiPtZNCR15B7h+lQAPiGyXXTQ5g==
X-Gm-Gg: AZFdTZc2DY4qyvGukReEvhlRdXEJ09L7g4ItZfErGjOCVsO6ZNaR/hff5b2M9+reSdk
	0Nk0FB9+O0njDIF09AMTo770oXsoBHVVKU04Wj94ouJHI3J0hIi4ZKfe7STICLWgYeH8wbudxQD
	1l1WvcarUiVxMgeVPxDTaIzv1M5+3VrL/zfdADhumOhhY9/+cXDR7/jinomaLKY+DNV1bDQxbZ3
	IeYtwh+9Mxghy515EldELhLTJH9uYcf8ef143f+dzpwEQE3qHhMFV+f1FmdHds1w2nbJ7+9+81Y
	nSe9DAzGijRbsFGFFsDZI9/xZt9QO2nFdqK8HIrOmbX4BcI3+jDixFMna7XNv8zCZ7JFpS5qJoh
	5dorGKokvSZGu8X1Ixilx0TZUVx2UVgnfXNRFDhLWIFUgSaHMtd+BwDtpgppJ4Hg2I8e9S0Cns5
	fPp2XdLdjB9C1GgXczTB0=
X-Received: by 2002:a05:693c:a79e:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38b27967f3dmr8850574eec.22.1798112944997;
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
X-Received: by 2002:a05:693c:a79e:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38b27967f3dmr8850518eec.22.1798112944439;
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:41 +0530
Subject: [PATCH v9 4/4] iommu/of: Add support for "iommu-ranges" on a
 device node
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
Message-Id: <20261224-add_iommu_ranges-v9-4-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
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
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=4668;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=u1I4s3VNtiIAwLAbk30eIJeICk9bVVg7nPgLR05Jw1Y=;
 b=+gAISOug05U1Lj9xeWKsUz94MlhNcMyNVxpSKJ8nuP16OKrDBSncYuISBTPEqiLDq9vO5jqov
 jiFUmkh0ePuDf6PFJ7ZSfEh2Vd95BoIK8xb1OY1rLfgZVk1DjBNFP0W
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX29vDiwGfyr+0
 QWbDTgKwlJ6T/A/VOPG9I+A/JOeuCKHImbsS9CZg182rS3O2lIS+jIaSdRgBZ+/pt8QFYnSkje8
 wh0zF6fwMp8nPrWpxkEj5k5rGgELXno=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d06b2 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=NeORdnCe0LA2B_GC58cA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: NKTQep9oa6KHsdX1L3WwETfXLxblemeZ
X-Proofpoint-ORIG-GUID: NKTQep9oa6KHsdX1L3WwETfXLxblemeZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX/dqnGxS2C++9
 V+1helzgpoNoG0SCLP+yp+PIZzrZq/ty2WMm0HUPBejljNrHwroDqu0f+K5bStg2sJTANZiyiHc
 OjUjOMtRnsRC/SBzF45RPzUv+o5NM8Zl+jVwi1NRcUe3X7arpgS2e/0Mdeve7r5SBJWRPZrw3a+
 /BHvQJAyIj/FZFMpe6oGOCDvFoS/qm35tkpT4O9Zrtjx6WekshtW68dFjJAYNPekUR6hco0BHYc
 94ZSsbEfYF8XrB/aDQ3Eo7fVq4rZ8xN/f7ZaFU031YCRe070Ty2owtFvA3hvdEzHAWRe7nqQXXO
 Fb5Q6KqvN0N+IjQQ/JSf/TtZYzNPBUibUEuxol2ROeJO3NZF7d81boKdN1TM+Zbr1Ta4gzfpwZ9
 2WqH0oH8s/CQnGUgxFVdco8G1KDb7z3fjcr+xnLgDrv/ykXi0HyseyOBqtkTZWnoGTSoAOt+D5/
 47yanAexpTgLPE0GFgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Reserving an IOVA address using "iommu-addresses" requires it to be
placed in the reserved-memory node. But when "iommu-addresses" is the
only property being described and there is no backing "reg" (i.e. no
actual reserved system memory), it does not really belong under
/reserved-memory. A device IOVA range is specific to its own address
space, and does not describe the system physical memory to make it
qualify under reserved-memory. Given this, place "iommu-addresses"
inside reserved-memory only when it is paired with a "reg", otherwise,
define it within the device own node.

Existing "iommu-addresses" property expects a phandle, which does
not make sense when the property is defined within the device node.
"iommu-ranges" was introduced to specify the device specific IOVA ranges
when there is no backing "reg".

Suggested-by: Rob Herring <robh@kernel.org>
Link: https://lore.kernel.org/all/CAL_JsqLGOz7Fh=AsM+g84=Uko10YXU4QN1buApD3CJMkOmsebA@mail.gmail.com/
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/of_iommu.c | 104 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 6675fc900e6c2d55b34c61dc9effaeb48e24f18f..32f91c1c8125fb1021ba93ed4ec1173ab57d367f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -190,6 +190,108 @@ iommu_resv_region_get_type(struct device *dev,
 	return IOMMU_RESV_RESERVED;
 }
 
+/**
+ * of_iommu_derive_resv_regions - derive reserved regions which
+ *                                are outside of iommu-ranges
+ * @dev: device for which to get reserved regions
+ * @list: reserved region list
+ *
+ * A device can describe its own usable IOVA ranges directly on its node
+ * via "iommu-ranges". Everything not under those ranges is derived
+ * as a reserved region so the IOMMU allocator won't use it. Entries may
+ * appear in any order in the property.
+ */
+static void of_iommu_derive_resv_regions(struct device *dev, struct list_head *list)
+{
+	struct of_iommu_range {
+		struct list_head node;
+		phys_addr_t start;
+		phys_addr_t end;
+	} *pos, *new, *next_range;
+	struct iommu_resv_region *region;
+	const __be32 *maps, *end;
+	struct list_head *prev;
+	phys_addr_t next = 0;
+	LIST_HEAD(ranges);
+	int size;
+
+	maps = of_get_property(dev->of_node, "iommu-ranges", &size);
+	if (!maps)
+		return;
+
+	end = maps + size / sizeof(__be32);
+
+	while (maps < end) {
+		phys_addr_t iova, iova_end;
+		resource_size_t length;
+
+		maps = of_translate_dma_region(dev->of_node, maps, &iova, &length);
+		if (!maps) {
+			dev_err(dev, "%pOF: failed to parse iommu-ranges\n",
+				dev->of_node);
+			goto exit;
+		}
+
+		if (!length)
+			continue;
+
+		iova_end = iova + length - 1;
+
+		if (iova_end < iova) {
+			dev_err(dev, "%pOF: iommu-ranges overflows address space\n",
+				dev->of_node);
+			goto exit;
+		}
+
+		prev = &ranges;
+		list_for_each_entry(pos, &ranges, node) {
+			if (pos->start > iova)
+				break;
+			prev = &pos->node;
+		}
+
+		new = kmalloc_obj(*new);
+		if (!new)
+			goto exit;
+
+		new->start = iova;
+		new->end = iova_end;
+		list_add(&new->node, prev);
+	}
+
+	if (list_empty(&ranges))
+		return;
+
+	list_for_each_entry_safe(pos, next_range, &ranges, node) {
+		if (pos->start > next) {
+			region = iommu_alloc_resv_region(next, pos->start - next, 0,
+							 IOMMU_RESV_RESERVED, GFP_KERNEL);
+			if (region)
+				list_add_tail(&region->list, list);
+		}
+
+		if (pos->end >= PHYS_ADDR_MAX - 1)
+			goto exit;
+
+		if (pos->end >= next)
+			next = pos->end + 1;
+
+		list_del(&pos->node);
+		kfree(pos);
+	}
+
+	region = iommu_alloc_resv_region(next, PHYS_ADDR_MAX - next, 0,
+					 IOMMU_RESV_RESERVED, GFP_KERNEL);
+	if (region)
+		list_add_tail(&region->list, list);
+
+exit:
+	list_for_each_entry_safe(pos, next_range, &ranges, node) {
+		list_del(&pos->node);
+		kfree(pos);
+	}
+}
+
 /**
  * of_iommu_get_resv_regions - reserved region driver helper for device tree
  * @dev: device for which to get reserved regions
@@ -264,5 +366,7 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
+
+	of_iommu_derive_resv_regions(dev, list);
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

