Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112918;
	b=RkXdDiSMKMpNo66VpDNFYbBurfkNHVmmvRfU/v4m3DJ2JoQqsYc+JPB3tEIqk6DI1V44
	 4C1h1DFjnn/2q7HCBSIthGEr2JxS71nCEguCDVXqadzTp6k8JXugNLWdORhMsKUsjuQQf
	 BYZibFTJt8WyWlygIEWOWKqpvkmyWTtnWtddCJJD0kHhebnxYZvtECRwZ1MYktlZomY95
	 PyxJNaHOoOlqpR3kJjzmTOvQKrl1k3JBK5xO9J2kVgcFsoH0Z9GRx/kvL+a0X45lNAGa5
	 rfA4BKsKQX1jMbEtCQx90MzPzeeSOaYnLpRGCBuRMJXY+WljzwIDUbzgqiywjYR/QHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
	b=yQsdXeSM6+aq/OzwGHPUhy+E/IiMzC+ibRekdXviDhWLsGKD/Sm85mDbKZ3S5b4uQtco
	 jwTeyVbQ5BSZg7YPKvOfSi048sAxGzvUBwq7gynmZqnv1sgzbz43LhcEiexWAbrET+r70
	 V7piUlpY3EPiVPWROq6SrDDQKCm3v5bYFr/FdHtm+zhZzD0mqDBC23lOp9UBTIOjXOmE6
	 CAx8JD1xRQJdB8BxIh1pCLUUibQDNLGH9Ib8U5NS4ud+TBKDKuxfO4BvryT7CuU65W51Q
	 ksg/UPMZIiISzv8ukq+Xnr/X9nagkV7jv9OLHCoGv55wl6fB9XuMh4sBJuTqlfoVPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFrhQNq8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B2E606A320
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFrhQNq8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93e7Z007911
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=; b=AurH5SM+1lYf77sw
	gxJ6fgvlz3+alE2iKiXFNq2josRH88MVgH0ccuJLaMC2ilCR2MMlrv8SJSoCQZHa
	NjsrquwtfMSA0DrGQAce9aZqwpKhsMLZ7pjfrNtVUOEeRo+EtWiv09ycoWVeVNJv
	e+2EOuBHET6VQ0jReBuqkzEdWWWSo7JrmLP0ImLM6n/4eo0YKMwitKl3TjLqAZn8
	aAUUiMnd1NFPmWUYS+WrZvmWvIBQEBwR62ifPCPIco8l6NnYvMGHChL4sFbuXTvg
	YDRA8EGKcbLI4qyUBb63LjdZR+5WLwXpa3uq2DeXaoJbxn/bUuCAhHnkd+UiwHb+
	nFy4nA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcun9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so4579658eec.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 03:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112916; x=1798717716; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=SFrhQNq8NsCDUKnomIgHBJLk6cAnkchbLBC9S/z7WXoxcdphVypB8gWSpzTPyr+oQ0
         g/LPowRdPjYVBNsnDy/8eCYKMeT/+MQHOBYD9XXlolImJt03aP3s60l4nYpoJjLwVYrg
         ZMwaRq414IsftcXmz4j8gZGi1CAwgA0u3mwgolabxT7mMQP8gMCmzNt96JA7edqLXgae
         DcPlMzZkrd+TSc3cbK6A/NfrUdwi5s993CTwPyMYYoYajjnDNxcAhf9kLrwRtB4O3nZC
         CKyMYB52PxX99+3Cq1HEWrZkfkevHj/MCPDc8oLQQEoLK0GDQlmXPIPvfaJYEh0pfwR7
         ZW7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112916; x=1798717716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=iUJOes5K838HoGpOK0erFN1AfKnMo/9xxGeZn/TO5Qo96jUPRzuWq2Uq26MkZFlStR
         +Ae6Tjj0lRUIIC+UXYeeXFPrVypZiXV0uBPR22R9f9HirdfTMMiH9mxZx67UQoKGi3jG
         7J/mID6NWGG05I1hYMDG58809nXzruxAyo8wE7mUFCpGpvUTWBTla/cSO0H7kArfkvWO
         xVQ6kRTYmGTpx6wo9S7uv698sM3f/QH2DnY06/FOMYhtaj19wRaF5vXlDdXmsQOg7rqa
         xjlsuFkcREFcOA/PzE/QFpLvmX8/xpjMKz3+ZA/v+n3Zd5tNHmaEF+zz7K9fRO7lTtuv
         OSWw==
X-Forwarded-Encrypted: i=1; AL+hErFC/XIG5A80h4wxUu7D7MWlYKrAY9oQas4h7MoBvCA2uANyCuLkkkxMZBuMEt50nvctm3JXEvVV8pKeUGrVxg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHs+gaoiQPvUE3z4Kyc0PSvo+dIQ2lupBLB2U9HCDd8N7WaXlR
	RPJlf8PLmcK4Ta3g+IFc4j78O8g2j1iAGKScVYarI7HbLZGxnjgfvrokEtuWa/96ZDoS/EPbJ5B
	5/NN6EVmTSOL4dB07eag4kJBPuRxTeI2VmfYvr90psAV9dUuG/P3adv2ck1kyf6WxmR6GMA==
X-Gm-Gg: AZFdTZca7z1rQI/3I4JKhdn+P7ZYuI8X0Pe5XHyRTJZAC4uYmfUIXNzw4BOguJeU7PH
	0LaPKmAKhnKnXsIlQCeDEZ1H3NYDNCU5GyJ/BCQIrZfPEgA8QE/0mPTF0mGFfSvTWpYHLoWEOr6
	IkRmVK/CgMQFDXILHHLCm+tFS+BtRJSCLqMjFNz7wuuWHvZ+q1pOE8ywU01/V+TWqs4TWAcL4Fy
	n/W/bAmqmcke5W7SrRVWiX3Kf8Kn0RPHK1OTrp94l6h/8gz1TkGpTDkjFy0kCD442c8x6dMBgMB
	m7+qZVW5DlaDgtKKM9uMyWQnP2u4LgpO/SKuwwzPmUiNZf+RnWOzVdty22lrWPZjZj3IEI2Gm7e
	TVr+veuh4xlV2GKio1CYHEqKJkI3HBsnwx2GqnyQUJjiX88yjfeRJ3tM7i8CG3P/RRBt6y16Yh/
	0iCS48qX+uWdALgJJ/T2I=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761324eec.31.1798112915767;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761298eec.31.1798112915233;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:34 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:38 +0530
Subject: [PATCH v9 1/4] iommu/dma: Keep reserved regions below the IOVA
 rbtree anchor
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
Message-Id: <20261224-add_iommu_ranges-v9-1-9bf2b7ef71c7@oss.qualcomm.com>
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
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=4349;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=fPfIj4uAAYnEws+j9Uf20yZB2gU6UzDLWgITNvi9rgY=;
 b=t3uHYzggHulXBjWriGG7UezRfovyBnuFqykdKj8jHyK8ZbDit8AamnFx8iPpDWG931a6eJVE8
 bqmLdfupGWjANFCY8K0rS6LJSiH56ob+Wst7H3ANuRv9Ivw4KY+qrX3
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXzsIs1GD07eji
 b5v6t9ZXbSiIcxF0jvUJ3FsnOFD2GMnSrXNdB3UORIIhBjd0jInawDsxgLaAA1iqdQuTEsDsJ9q
 iiUakL5ydDv7G4KA6toKh+XYje7hTiA=
X-Proofpoint-ORIG-GUID: ZtUo6elqR_DA9KfM-ewCHr_76o3D46ia
X-Proofpoint-GUID: ZtUo6elqR_DA9KfM-ewCHr_76o3D46ia
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d0694 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=eIp4npGfK-wtcHCMcLwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX7qiFXScnSXJ3
 GRHx0Za7gGdsYhpA/lbQBJHLzxbKuZ8uljKkSgl5bd6zPsoTgpCCCPFqL9WkaAg5IS1oCHjgnVi
 z81SMFOAA+nAe5m0R3DPAEmwARm1BJzwjljhrhHbhSunrJi94kqecMBJOjoJdw5186ochbbkGZO
 lXLruvziJZfUe/Sy0eaoOgdGIR/PSvBNfiK7Wod2zOS6EvZcvvpmrKj4PDvlrOO/DoO6HegqNSV
 WE0NMyxqYKsm5YjKbg8HdVvterQ+/cKvGOu3lI+kHSV6WFnzo3Q+ltZ/lV/cZfwnkjA+UyIgHhl
 2r2u4lgrcPv9Sc3BUhgl+syAEpmu67Nq4QKciNJSoDlIHJiO9r1BvMiJXzh3x3O4pmkcz62OUav
 ULc5ohJK2ABZxli3EgXclfirZNJDqhD0g5Pe2oNNnEMe1DAdolgXo7+BSXiTo3GvjuDkVR9HOro
 TRgfNEJYVE9SNF7SEjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

The IOVA allocator tracks address ranges by page frame number (PFN).
The highest node in its rbtree is a fixed anchor at PFN ~0UL, which is
embedded in the DMA cookie. dma-iommu converts reserved regions to PFNs
with iova_pfn(), which returns unsigned long. On x86-32 with PAE,
addresses are 64-bit but unsigned long is 32-bit, so the upper bits of
the PFN are lost.
A reserved region that ends at the top of the address space then gets
the anchor's PFN. reserve_iova() merges it into the anchor and lowers
the anchor's pfn_lo. At teardown, free_iova_mem() no longer recognises
the anchor and frees it to iova_cache, which corrupts the slab. PCI host
bridge windows above 16TiB and the reservation after the last PCI DMA
window hit the same problem.
Compute the PFNs in u64. Skip ranges that start above the PFN space and
clamp the end one PFN below the anchor. The allocator never hands out
those IOVAs, so nothing is lost. On 64-bit, PFNs never reach ~0UL, so
nothing changes there.

Fixes: fade1ec055dc ("iommu/dma: Avoid PCI host bridge windows")
Fixes: 7c1b058c8b5a ("iommu/dma: Handle IOMMU API reserved regions")
Fixes: aadad097cd46 ("iommu/dma: Reserve IOVA for PCIe inaccessible DMA address")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-195658@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/dma-iommu.c | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af53712023623b21c0bff359b18a74c42db6082..3a1c46110a252db1154201ae1c18d773d17b9a28 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -505,12 +505,27 @@ static int iommu_dma_ranges_sort(void *priv, const struct list_head *a,
 	return res_a->res->start > res_b->res->start;
 }
 
+/*
+ * IOVA PFNs are unsigned long, and ~0UL is the rbtree anchor. On 32-bit
+ * with a 64-bit dma_addr_t, iova_pfn() would truncate the range. Compute
+ * the PFNs in u64 instead, skip a range that starts beyond the PFN space
+ * and clamp its end below the anchor. Such IOVAs cannot be allocated.
+ */
+static void iova_reserve_range(struct iova_domain *iovad, u64 start, u64 end)
+{
+	u64 lo = start >> iova_shift(iovad);
+	u64 hi = end >> iova_shift(iovad);
+
+	if (lo < ULONG_MAX)
+		reserve_iova(iovad, lo, min(hi, ULONG_MAX - 1));
+}
+
 static int iova_reserve_pci_window_fn(phys_addr_t start, phys_addr_t end,
 				      void *data)
 {
 	struct iova_domain *iovad = data;
 
-	reserve_iova(iovad, iova_pfn(iovad, start), iova_pfn(iovad, end));
+	iova_reserve_range(iovad, start, end);
 	return 0;
 }
 
@@ -519,7 +534,6 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 {
 	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
 	struct resource_entry *window;
-	unsigned long lo, hi;
 	phys_addr_t start = 0, end;
 	int ret;
 
@@ -534,9 +548,7 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 		end = window->res->start - window->offset;
 resv_iova:
 		if (end > start) {
-			lo = iova_pfn(iovad, start);
-			hi = iova_pfn(iovad, end);
-			reserve_iova(iovad, lo, hi);
+			iova_reserve_range(iovad, start, end);
 		} else if (end < start) {
 			/* DMA ranges should be non-overlapping */
 			dev_err(&dev->dev,
@@ -574,15 +586,12 @@ static int iova_reserve_iommu_regions(struct device *dev,
 
 	iommu_get_resv_regions(dev, &resv_regions);
 	list_for_each_entry(region, &resv_regions, list) {
-		unsigned long lo, hi;
-
 		/* We ARE the software that manages these! */
 		if (region->type == IOMMU_RESV_SW_MSI)
 			continue;
 
-		lo = iova_pfn(iovad, region->start);
-		hi = iova_pfn(iovad, region->start + region->length - 1);
-		reserve_iova(iovad, lo, hi);
+		iova_reserve_range(iovad, region->start,
+				   region->start + region->length - 1);
 
 		if (region->type == IOMMU_RESV_MSI)
 			ret = cookie_init_hw_msi_region(cookie, region->start,

-- 
2.34.1

