Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112937;
	b=IUPQVNDWFosCfQLY0IMg+Zt/I1Q5nwf17DFIszBTxH+YNz76v5i/cp7cZjEgiRHDam/T
	 VzgWDwLiZN/iy3a+YDyXZM/6FM70P3iya4cw9im7k8DHv2fs/HMGvp77Saa2ld2Jpo9fG
	 NUq4WjVVluzDM0k4RWWUg4CJ2WuiKg7dlq+vW+VEaG65INjDJeOW300VcvyHpd+433ReR
	 X2qcyVURrUNFUmcQ3mqOozp1Hzi4INmslmUwP8X7NBFZbix8pH+bQXSeLxgbyWhFq9TEa
	 +7zBgT6xYGhv8TuSKBlA+B5c/A2FFRkNE8Y9489ldWJfmJKDP0PG7Mm8VjctggZhgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=XJlzgGXSKDUNY+qto1cMpcRMZk9mPgPKX8xgUTva02EZEZYMaloldKGIFu4SfgCjZHNx
	 r8L7lV+Zzl8HtNGVVnXHlQ1690MOAdOnvJoA+DZa/5D7tYKDgKz/4JAGEfslOj/KnF7w5
	 WbjUBxomXNXp4kvT7gQwMtON+/CpIlcbWtO7p0hkyktzUsG77X9wpg+LzzB61iXzAK0Db
	 PKiNvsM4cMSz832QXwDSON+Su8+cbqPlC/eEXcm0RaiZafft/WJoPGhdZABEd2wCfDXf7
	 xHdyYekr7332gW8YVdsxRbUiHOWevk0mi9pEyJcg9hnKnx9FEeUccsAMNipl27B06tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve7oHsuf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05AA606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve7oHsuf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOAR44V2364862
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndg6mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aac41160eso6351523eec.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 03:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112935; x=1798717735; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=Ve7oHsufhzCvLjX7QoeHJ3SOAGA4J/4QNDJ7CtMUVVih7oVJEqyTnSa5iLf3FTqSCD
         ZOhFUV6MdubifiAWTNUKmpN3w+8LcuUJIZr9mo8gihYRIJYDC3qdieFZzS43LLe2RYEU
         XVtSnvq3/CsYWVOODeu0QGiu1VuAfqBqC4f9VMNUyFUetfIjkCO1xxtBckJcZEDllLqC
         VTJ1xbV4eSXMxPHQ8kBHMoevczWi+13nhhbWGLGgPaJqwvGgzwSQnQobO+0Ucfch3RvH
         CriXPOcvdF02QxO84Mg6tHMKVP8yNgEAj/Riyzqn6guZ8lT3iMK2uh1A63+mWp3r8tS9
         N7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112935; x=1798717735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=zcFBEW+WaECnQvETWdXIcGkJOKMk57kQ1EDRA7IMGHhMxDpFimTwXKjSgmwHj6630u
         IlbBoT9C1zAc290nb8ROzXrwf5MtbBT4QfC9Br5esC8xWBjWI+j2z2c80EcjgaikqkKQ
         mH2hBoft1RcB5OBa5ewpR4gHmRRS3Zhw5TRaFaImBmEKMADxhA5towUh6BLxtPbQVbWn
         /Zj6i9nvrr4UMV/q2MBMiRU3gUtHw57IjlOvCJLVlZCtE49eC5ytV0Htn/I1+t9hdxeT
         StoFB7cxADey3Ep/2gl2sMVXcGA8RYxXfTjIymlFQcsZZJO0utz+wCxbl7rd/K1Vws4Z
         9FAw==
X-Forwarded-Encrypted: i=1; AL+hErG+q4otfa4GuFZ4o4BcEH3ugxxfcK07Nnv/3jezdbQT+hHPrywU8xpLjbONjblnd9mDkU/YbXoMJhDlnIv1RQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHL59DkHtM9S3XXaaqedEYjHizdJjjEmgUx25+szg5p8UGuJkHW
	WeftWYR/HCBxXHsbB1sNyowR1FKtuoNQwstIPwPGd3nxlnKBoFMPWTbQzpGxHkRpNcfxfO0pHmy
	Gwp4IXPIk/FQuzMqH2lqhe3Kku7HwYsschQPOvmvwF+Um4AFzXk2kwszlZJuYwS/Iie6onw==
X-Gm-Gg: AZFdTZdchUPScu+T+lAdRkUyBi8F+8yz07jlrc3zFrua+IBhG+Q/TwXBTbwf0DhCdmP
	xW8YjuVKm3jEFTM1+zl9FYGuWPo0PJC+HUCiQ8LT4fp5DRJKrBCqqNS2rI5BYXbWLER37KrnyyW
	9CcU0I2zC/zMqmiGuoZ87iROJbSqtYuHBoBsOAqMieYRmQnfjhMBGVZ9Rk4TSXtgDj1lSuJJwU3
	E2yjI7zFycPNZhz2vrSkHSkfbFBn0bah38Qd9ya5QDUx7xQMA9MI0hjSKtSaFNbr1EAJzz2wuAL
	1rmeDFzmVh77f2kBGlPKNyD7amBHgfeyfqcjx7m891HlLNc1XNr62VVIlmdJkqd4FFSClrjs+SW
	cr/lJNRf0qC5VytfQG+JKO/UUWpUEfKEYiPItmlzsIxy91MKoVgzrKFSqTLXnWHm7NsZG7Ph3Nr
	BqdmiUxK1/KgXruI/Azko=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867567eec.9.1798112935343;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX3b/vtI8dK7D5
 JlF3D/wx6o/b12mltjqhIQpotM4+GIJG9LQ7EQRIGFtTJuREP2zcdc0CWGT3f4x/jeq9QjEn2XP
 Z6nTabR2PKWOCZM+N7bjRw6l/Lu84rw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXxDcNHdbXsLHe
 qdxXQqcjseuYZI3pGyrUWBFb8D6cZId6HbXXjLw//ayTgTbyB8COQxmKMTKM2zgALYl/jwtsVuQ
 8g2GLf6N151MAIkAJmjXSW4GTRsedL1U6DZ0TNX43Nw/XOj/loIVSN76ST03Hzymk02/zEVUmcC
 DYAQyjjfrC6wL6MB9lDfOYNtbzOSXPwoFrL9GZRr4hGE+7Sa2BJup+bLSmGSHMv74SaKxT+4elf
 atIk/76vshNlZ6FmYDFDaxmm/DoqNL5lV3a/D4w0Bp+M5lFGqCIMl6UQ82Z32x3h4c9P+DeP494
 0M8TwsLq+MDyqyAZ7tGyPtN6uNfary3q0GK7rNc/Ic0NLQPSmUWd4m5GiHO6Ma2888NxrgYWa/N
 x/JymHJoJ6xGcYMnr65xHZlaQIxE1c7zW2lPH5m5XEsxV0mrouKOuogTRoId9KU5b8VXRJJp8Oz
 VKHJWb3EBxBPXP9tJ7Q==
X-Proofpoint-GUID: oBlFd6ese3RXq574wZoXPng4pqFQMA3O
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: oBlFd6ese3RXq574wZoXPng4pqFQMA3O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

