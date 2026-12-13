Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188220;
	b=weiwvSP9mmN1+dQw6uO/5+twDzWWZ21PUnrTuVyvNxB8/E6Dib95C/5PlEdGiwcx8Snr
	 wSunjpl341hjjyL86Fc+SJXFWIXjAoUQQFovUffVHKw3g/rjqtvN+50OkwXLLsC76J/vy
	 P/84uWKa7+W4+wPly/qJfaPabFBgNXikfH8Buk0E1alQn4QVl9/6gjiUqQ+imojrvnK5C
	 A9IoLPcM2fD+6Tt1WutN/G6cboNema3kSSfHZuMzI5hSVn4/PF10rzG2YUIEvp8oIK+tJ
	 3dLtZEdICpuNgRWf6khlWyBTqckmUhtJvkGRrbeMhriu97gNZePsU/6UOpRC6v38DcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188220;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oeWVP5Nx0qoFg57Vqok1WevX110kMXPS3Vmgbh5HH5c=;
	b=3kaEu2VLhUWhv3H+ps7xu5M7udf6VqiIYNceQ0g9ERcA3CH75vLOyXpDnjg+d1b4P2LT
	 vow0VI+7VxFozboPrCMchBlzvM2fo+1JlSv+lfaTAtkMfwIzaGlHhJ9kjQ+LtWewdXkZ8
	 sF3rVhzY5Nx8UXQ1DEDVZePqWQ5h9SScGU66664wQuxcnH632Y6hmzLSxzcMyl2wjMQGM
	 NIDxonfPDfTD2IG7neiyst4tZ67/WniqzWTss8OBc/xd0d8MM4A0CTLQShKZQB5qKofaS
	 aZ6V5e01muG3p/ETSDXd7pEnzsZhEJ1FdTX0jhpOxR2EZD3y1qCam/xFMnSjOsOuzuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K1NoD2zd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EEF606A329
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 18:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EEF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K1NoD2zd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y06lsJfJ8Hk8ztsokGNw3SRrORS/3ikzlYugtSk6kTbW3/bcXzYtip04N4uwXN3z8NnV1+JBcxHB2dU3L4qhDI3PwJYj2wJz27OymRu3GG3zMruLi2gz/2KSHRP8HC1pVQa/TuZtrUuK2BDiM7MjVBmoRbBmvNY+gxpVLOT07txc1r5dBb0fck05l7k0dazkOWoBu2JMiFrKxlm1ldsGl10Ad1nAaDxQTLUhazl07uAXUwGFmaR2kvJvIEg7ORG4ftye4I7jPWpdIq5QIK1wzwr1m8cnlibWmOIGN0PuaoHtRf260xhYuL/ViwfEGBYlwPOE6ZWV3W/qjWMDtXzzJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oeWVP5Nx0qoFg57Vqok1WevX110kMXPS3Vmgbh5HH5c=;
 b=qreynmhgnZvFlqRaGKeax0vVqQtflYJl879/EN/ZGOn82uy/SHOQTQ3KWqHDeQiUKMQIZjLR6/VAtwB/iDuzPPs272qooeV/hfHpeId+yBNF1HkWRISmxjNZltDy52rmuJ3l8P7hItKPws4mnjcINj/ieqgQthqCaARIi3i+gvma5+BA7013kgNMD9YvqipzAGrsNNDLSUVSnyAqBWMC7qmkSfEbkU6gktCrx8JaEu+V+7JQr42ELSBxcmB1X+L8NRVc/a9AjY33/WPlG2FVuNVkQxIMVv2iOYVaSsTd/MtCgePA8SC/w8FhNCDSOhFP0dw+moGwqHs8oR+XWr/Okw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oeWVP5Nx0qoFg57Vqok1WevX110kMXPS3Vmgbh5HH5c=;
 b=K1NoD2zdl+TTse2lILSOBRd8sP3wAoq8anfhaliInPKbHai+RofTiA5rBp2A2WCLDQx/WPQf4pxCeUpLUYapJx2Sq+VPLzLklBK0WtPmvN6wT6tun4/r4UB1WjJFNgIMn6LOAXkQS122vD0G5Ajlr/kkX/rx2wdlRYRDxmB0kAWZneCVG7lBS3cHeKIRxNmFbCd6VAUjkqrDByXI/frR0ORrBwp42N5mCRztKFmOrKAs7IwySePfASGpJC2KFtkL7CtoN93V8dT1pf7pT46ORygIfwbp/YlgKsDiYs/1Pcso4p6YmZ1lwaPVdTm2gua7FalAnuyUfWaZKRwpaqoJGA==
Received: from CH0PR03CA0375.namprd03.prod.outlook.com (2603:10b6:610:119::25)
 by DS0PR12MB7509.namprd12.prod.outlook.com (2603:10b6:8:137::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 18:56:54 +0000
Received: from CH2PEPF000166BD.namprd04.prod.outlook.com
 (2603:10b6:610:119:cafe::ac) by CH0PR03CA0375.outlook.office365.com
 (2603:10b6:610:119::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun,
 13 Dec 2026 18:56:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166BD.mail.protection.outlook.com (10.167.252.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:54 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:38 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:34 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
	<sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>
Subject: [PATCH v3 5/9] vfio/pci: Pass the excluded range of vfio_pci_core_do_io_rw() as a range
Date: Mon, 14 Dec 2026 00:25:53 +0530
Message-ID: <20261213185557.4160807-6-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BD:EE_|DS0PR12MB7509:EE_
X-MS-Office365-Filtering-Correlation-Id: bf7ff337-45dc-42ce-ded0-08df594adad8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	5X4XuqzWiS5Up1cD0dsdkRz78eJptpH+zGClirJ++PAZV3dTcseeNsVJI+zC3Fm3mN2NJ8FrGO9uCrNlFAJCCarACYORXCGxd1gOgxJ4weFmQ04YZqdE1e4ObiDXgzIpIlym46qo/Dzip7wvzVkA00dRyMAxmPZY0K+GgU9rKfwHEwkMyJVsspAYjlA9FPN+bM/wZC+4u+3J/koSmgpVp79jEU5wBBx8az8DiV3P8kMg1kntJOPYSX6+gfjdUCiT6EbJokxuZhWvz3AY8J1i1n68BjoXGkxqPl4wn6C/xSaFGn0neTg2+wSGrd2XT0NZQQUjG/CYPzDbT+5gXVg80gEVmC9TFNO+PJPJsSyD0PtWUrqIrh7DTgP9gwLqgsMuXuczaKoUxYjezRWNRj8NK4P/Va1G4yYBkDhiuXqL3iAzexlm8cK4n11pFVXKkMtKd/N9mO82aK3yG3+dxnRkLyKN7tgO5yMJQ0Ksd8Vny+Ub4v6LLwsFz8zHGSu4IgLj18UGqgbHSafBhOzQ9Akzo6Qyo4UvEQkcpo/BlUSJ1m09PytRGkYx7fD6Iq3G9QKmmmEGYB8uF8GPngxrBjLzR2+wrLlsdcq0YwDCshy6xWBea0YsCKy95ghtN5xJIsP0Nf+S2sTK78BShV4Br5+RrgmvS4GSWv6ErAt+gx7cAcIe04Y7EGOf62GSYbmBBdxgzhGyMhej+WbQRLCbXKl+Cg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cxGcqYaUV8TA73QPRClobBpBo1d92piTYYf0ckKLWepT4f1JD9gCjgMPGDqkehcpCsp7fMhkQ2ojNRoRK1ohCPZ9GuTCy+4lkwUOkOGeFa/ruDqd8q5UNNxRx05fO2NeNqMPYhQ+ErrUI91JtCGaXECVzuDZrOJYH9Rn9cF0w9R3+gliHvAHn+3thlaGsgkwoxHqTHdFswjLeBKKpAgQt86VwVw3hIH/KHjujzzW6NTRtAwcXXBf+/NseEsm3KZPIe96XHiyCowquhyoYIa2KC+3a/5ivaBu9myL9Q1+mThg+cQDijT9GhOwqNaHQhkxJ59HRHhUlivMPfVTBZNz1hdg3g62mpFUM4NP2xAfvf+5oyEOtmzQsbp9A4d+5rA6JGOXU7kT+Lu+n1ksrvh2rC6HLqAE6G1CeE622fSUi7bYS915TnKakMWt7jcUmakI
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:54.2537
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf7ff337-45dc-42ce-ded0-08df594adad8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7509

From: Manish Honap <mhonap@nvidia.com>

A BAR of a CXL device can hold the HDM decoder registers as well as
the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
excluded range. Replace x_start and x_end with a pointer to a struct
range. A caller that does not exclude a range passes NULL.

No functional change.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/nvgrace-gpu/main.c |  4 ++--
 drivers/vfio/pci/vfio_pci_rdwr.c    | 34 ++++++++++++++++++-----------
 include/linux/vfio_pci_core.h       |  5 +++--
 3 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 994ff2227bb9..f75d073d740b 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -787,7 +787,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					     nvdev->resmem.ioaddr,
 					     buf, offset, mem_count,
-					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
+					     NULL, false, VFIO_PCI_IO_WIDTH_8);
 	}
 
 	return ret < 0 ? ret : 0;
@@ -925,7 +925,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					     nvdev->resmem.ioaddr,
 					     (char __user *)buf, pos, mem_count,
-					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
+					     NULL, true, VFIO_PCI_IO_WIDTH_8);
 	}
 
 	return ret < 0 ? ret : 0;
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 5cd033b78093..36ad643f7196 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -127,17 +127,19 @@ VFIO_IORDWR(32)
 VFIO_IORDWR(64)
 
 /*
- * Read or write from an __iomem region (MMIO or I/O port) with an excluded
- * range which is inaccessible.  The excluded range drops writes and fills
- * reads with -1.  This is intended for handling MSI-X vector tables and
+ * Read or write from an __iomem region (MMIO or I/O port) with an optional
+ * excluded range which is inaccessible.  The excluded range drops writes and
+ * fills reads with -1.  This is intended for handling MSI-X vector tables and
  * leftover space for ROM BARs.
  */
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count,
+			       const struct range *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width)
 {
+	u64 x_start = excluded ? excluded->start : 0;
+	u64 x_end = excluded ? excluded->end + 1 : 0;
 	ssize_t done = 0;
 	int ret;
 
@@ -204,7 +206,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	struct pci_dev *pdev = vdev->pdev;
 	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
 	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
-	size_t x_start = 0, x_end = 0;
+	struct range x, *excluded = NULL;
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
@@ -224,20 +226,25 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	count = min(count, (size_t)(end - pos));
 
 	if (bar == PCI_ROM_RESOURCE) {
+		size_t rom_start;
+
 		/*
 		 * The ROM can fill less space than the BAR, so we start the
 		 * excluded range at the end of the actual ROM.  This makes
 		 * filling large ROM BARs much faster.
 		 */
 		if (pci_resource_start(pdev, bar)) {
-			io = pci_map_rom(pdev, &x_start);
+			io = pci_map_rom(pdev, &rom_start);
 		} else {
 			io = ioremap(pdev->rom, pdev->romlen);
-			x_start = pdev->romlen;
+			rom_start = pdev->romlen;
 		}
 		if (!io)
 			return -ENOMEM;
-		x_end = end;
+		if (rom_start < end) {
+			x = DEFINE_RANGE(rom_start, end - 1);
+			excluded = &x;
+		}
 
 		/*
 		 * Certain devices (e.g. Intel X710) don't support qword
@@ -257,12 +264,13 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	}
 
 	if (bar == vdev->msix_bar) {
-		x_start = vdev->msix_offset;
-		x_end = vdev->msix_offset + vdev->msix_size;
+		x = DEFINE_RANGE(vdev->msix_offset,
+				 vdev->msix_offset + vdev->msix_size - 1);
+		excluded = &x;
 	}
 
 	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
-				      count, x_start, x_end, iswrite, max_width);
+				      count, excluded, iswrite, max_width);
 
 	if (done >= 0)
 		*ppos += done;
@@ -336,7 +344,7 @@ ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	 * to the memory enable bit in the command register.
 	 */
 	done = vfio_pci_core_do_io_rw(vdev, false, iomem, buf, off, count,
-				      0, 0, iswrite, VFIO_PCI_IO_WIDTH_4);
+				      NULL, iswrite, VFIO_PCI_IO_WIDTH_4);
 
 	vga_put(vdev->pdev, rsrc);
 
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..d311534b185d 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -18,6 +18,7 @@
 #include <linux/uuid.h>
 #include <linux/notifier.h>
 #include <linux/pm.h>
+#include <linux/range.h>
 
 #ifndef VFIO_PCI_CORE_H
 #define VFIO_PCI_CORE_H
@@ -196,8 +197,8 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev);
 void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count,
+			       const struct range *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width);
 bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
 bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,
-- 
2.53.0

