Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204037;
	b=srB9JSkFo/tyclq/LSjC/rGzLgYuX8r6nCef021y2R5g9Bv+tg1Yd+3cLo1xBNj6yIU+
	 qqFerbakZBxXKHtUMs7z0dmAxW09x6Qo8xzAuAHPuyhAbh58OCseQJW0PMaOoGga37HKr
	 koclDAuusC48621ohCLbbFOL5dvGnbrX4a2HjL8L/hjwRzXoi5Mo3q5n0TgBULZQo7yw3
	 TBzwn8MruwLd/+q7V6m4yTxwo7sVIvN2XBVTShMcnItWjmpvAQgJzWmjnBNzUUja2Ga4I
	 8ZOIy1llyX3kdwfa76wsn4c1qozjJt+zmUd14X2oH4ZtsDgh9Ukk1h5jWstI92IOMkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204037;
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
	bh=bUfcMEdytG61CnpC34AnnM0DPDgy7YaFQJzqItGXBlk=;
	b=5NGHs99m+stL3ysCB/hRg1O/C0pcENvKGB6QnBKFrckkIw2hO84+043okRG1pkaO8sK1
	 Bh3lihiTF2YkFSfloK2FgYtJ+14wtZ/sNcuh6TwdOE5ZyjbtDqm3YxYZ5duNuME9xXXjH
	 CUB4aGddNUS5Sq7EqINKc+ncUkmXJQOfVW9cOSV/yFMgERFRc8agIDgYrloBAhVgodEHY
	 8UVUtcPmpTwQWS+gQfqdtpXGfhdl5Jg7YRVDHqhCGpK17R7HqCVUyTLxWyaMP00t66+DO
	 FlytBjN7/9q/nLRXHDFPZdLHDrseNoOLtQnquqx4uefSOi09/8SjEdHmNlpn3d0h/bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JTKo6c7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.18
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45325606A327
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 09:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45325606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JTKo6c7G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MIWr3XTI149EhJd8VmrR5J6EGE05ruuC9WQjTHHPtY4o+Y68gOdYvFn81eP7zcINzizdZaUBt+Azr+bpKX9yoWV/I64oLQ6uzhhsAnu1GYMCe8nZAvnTwN09tYrWPzyKjeDjtwGwPfK/MDQlMqq9mLDu8y0HSl0mI11TS7DGHlrdOuFlNIXCBSlTt/2i+SO0ZnBnts+ZEcJ/eISgAyRFVWWeRtvwh0otob8cPISO6KPiMb/ezAXSJX2ANhMzip6eHMYp4U29aX0QOsp2FXEP6doUgkLtekjIKsI4oiyh3gqDkSAWJhYsDry+d7H5QTHOgXGGzU4GSOOqqq+dP2ESag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bUfcMEdytG61CnpC34AnnM0DPDgy7YaFQJzqItGXBlk=;
 b=DIUwHxGsopSXSbgYnbxbNAR0QIScnMXnB4FP6bfsFluRV3h1SHYcyR/LcfEkSYpkx/HPsI4DNQyYBdP7f9nDTTMHqyc0PvddllT6PEDWC9s4wahsV5orHA7n3J4/G6PcHcu6ur6gOtdmy4oAmvYAqwJMlv87gekFLN1iRuuWIttp1xuE5nLbzYFfEzSQdng7WmVeATnd9lEmrFlzO06+hc2+Cqnl+I50R9xXG+WkMrjosuJq+LRZqEIh9KCz+7Me5LMSlAT1j8mWp/4O3QSJozrXEIK2lwhFBPHJgeX2pSGUwMyRbPf3E3xQtovx0wB+uoH9hhivwQAh4QI4r7clNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bUfcMEdytG61CnpC34AnnM0DPDgy7YaFQJzqItGXBlk=;
 b=JTKo6c7GNTJolGZ0f2wDSFLBipYJFiIIBcu3kJvvpVfsNONANCjYb7HPD2mcQ2fOsQo0ffCnAU7PalZjz2iIv1XeJUmoi69FJ5NhprkIUaH4nK1/WPvJllMfW3JzSgzQ4LBVW1xiFSEz2OZUXIpSb9bViT44oNqeXihCHPOYRSXII9vmskp5QGcOkaRr/bvNnbmeIj1kdexI4Yy2v7vjZdYN9goNSc3pbYIOzkzPjHTd2slkkvXJArj3B67Gc5w5QY3lAoFdtqgZZ+l5WUTG9p9r+ISDq3HzBMjbsRJbSN6LmcGh0Zd2jXMplUXogztq90wex6BPW2KytLmVvwFXXw==
Received: from PH7P220CA0178.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::17)
 by CH2PR12MB4150.namprd12.prod.outlook.com (2603:10b6:610:a6::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:33:51 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:33b:cafe::71) by PH7P220CA0178.outlook.office365.com
 (2603:10b6:510:33b::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:33:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:33:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:33:33 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:33:30 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH 4/5] vfio/pci: Advertise the mmap areas around excluded ranges
Date: Wed, 2 Dec 2026 15:02:49 +0530
Message-ID: <20261202093250.1683744-5-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202093250.1683744-1-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|CH2PR12MB4150:EE_
X-MS-Office365-Filtering-Correlation-Id: 6afb1298-3e1a-4210-8264-08df5057601a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Tu3lsH2g5feyc4At7vZIkCVGvYRPRUlMFeVe+HuSnz3VIlXnP3GbyqD7jVxJoqhmfEqTsulWcJejh7GzzA9jyJlhO76r7vXAYd45fvKJV/YNdAb9GO+Ci+5sZ+ey5JcAGkwkO2QY6+w0aeLwxV02qN+7dmeuYsS4zPh94Sj5SxEbw5LnTMzBFw++hWlPsCkKDgtU8qjHZA8Emz8E61+1gJO4jmb0P0n0SgdZXqEbhGV/lrVJTUWkyG/+c60cz+rbeRIfgAKwZgJ8WQnENQoZWC5AuhjzD55eEkE1FSYbWGg4N0YfAqLAbqkbgZS4ZIS08o5+1AGfGQJyPAnVYct5rTqbDKQiQ3lU767ddJ4dMvQQW/hRGJbiy2Jfuj/U7Q9jxv1vlCU7PHSlGGLyfynzHGYGEDrkgGF1T5kjhtS9rqdb4CR7PkR7UlcNh9PsBMJ1Kl3qSGLdeA8UpFQQDFmU49+c1BvihZGVxYbUvRfuFLmjT0CQpkN+IH4irS99ne6sOvqdK/S9x2QD+OK1zB4qGDpjoXezyTAFIxJhEVOw6Oud46ELhR32FtWPHmAv+O8Vi7a4lyQL1YsR1oH0zBYpwpCiih19bRzp5tSbVZUKXFn0w/8TMxgE8L7wV723vKgowTCjDyZcIc8Ya0po04G2UtAVrMIsJA77Xx0TWQUVD6NSANyR3p1XQdwRGl++5y3BkZNAmRl0oyFJ2XLetXx8ug==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pQj5h/2cAgRlY/fbIlvbf443hqdyvkAgsYleopihZy5LTZgHAacA2NYCXcZXU39cMW6C2NDsMxNbk379W2VrUSrfgc9pyuaVr5jFlwxNiZJv4VPhZc1T0xsfn3YT2dWOurl6gWJBRCZ8R1nQe1JYsBG2d3SpvYaIuuH/4GOwdmiUzFIFRlQ4YsfFBIcu4mIGnvgTq7dnOVnNYSu/JCTuzidAZK2hnyxSs8p6p30x9MnEvZUxI238lv3eMqdoH54UIsur0m2ZeR59jUZeQ/fMxSsbOeLumV1cqyevXM9RbEJfdEzsvWyTXuZK2hj0GjHEazn0fchI0LNFQeoe6QZvTDZZoJy8PMVMcAbIQRD9ftwJ0+oSq/uso0Din8mrdc4DvUPiHxDfD7Pa8FydBy38QgTHecqDiD65rfGDqOeqUcVmEqU/MbwdwKFEP6M/+aRY
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:33:51.3482
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6afb1298-3e1a-4210-8264-08df5057601a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4150

From: Manish Honap <mhonap@nvidia.com>

A range excluded from mmap must not be reachable through an mmap of its
BAR. Refuse an mmap that overlaps such a range, and advertise the BAR
with a sparse mmap capability that lists the areas between the excluded
ranges, so a VMM maps those and traps the rest.

Commit a32295c612c5 ("vfio-pci: Allow mapping MSIX BAR") removed such a
hole around the MSI-X table, because with pages larger than 4KB it also
hid the registers next to the table. The hole comes back only for ranges
excluded from mmap. VFIO_REGION_INFO_CAP_MSIX_MAPPABLE is not reported
when such a range covers the pages of the MSI-X table.

A BAR without mmap-excluded range does not get new capability. The MSI-X
table is excluded from read and write only, so the MSI-X BAR is
unchanged.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index ec09d58405fd..0b9da823456e 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -988,17 +988,81 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 	return walk.ret;
 }
 
+static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
+					int bar, u64 start, u64 len, u32 flags)
+{
+	struct range r = DEFINE_RANGE(start, start + len - 1);
+	struct vfio_pci_excluded_range *x;
+
+	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
+		if ((x->flags & flags) && range_overlaps(&x->range, &r))
+			return true;
+	}
+
+	return false;
+}
+
 static int msix_mmappable_cap(struct vfio_pci_core_device *vdev,
 			      struct vfio_info_cap *caps)
 {
+	u64 start = ALIGN_DOWN(vdev->msix_offset, PAGE_SIZE);
+	u64 end = ALIGN((u64)vdev->msix_offset + vdev->msix_size, PAGE_SIZE);
 	struct vfio_info_cap_header header = {
 		.id = VFIO_REGION_INFO_CAP_MSIX_MAPPABLE,
 		.version = 1
 	};
 
+	if (vfio_pci_bar_range_excluded(vdev, vdev->msix_bar, start,
+					end - start, VFIO_PCI_EXCLUDE_MMAP))
+		return 0;
+
 	return vfio_info_add_capability(caps, &header, sizeof(header));
 }
 
+static int vfio_pci_excluded_sparse_cap(struct vfio_pci_core_device *vdev,
+					int bar, struct vfio_info_cap *caps)
+{
+	u64 bar_len = pci_resource_len(vdev->pdev, bar);
+	struct vfio_pci_excluded_range *x;
+	u32 count = 0, i = 0;
+	u64 pos = 0;
+
+	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
+		if (x->flags & VFIO_PCI_EXCLUDE_MMAP)
+			count++;
+	}
+	if (!count)
+		return 0;
+
+	struct vfio_region_info_cap_sparse_mmap *sparse __free(kfree) =
+		kzalloc_flex(*sparse, areas, count + 1);
+	if (!sparse)
+		return -ENOMEM;
+
+	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
+		u64 hole = ALIGN_DOWN(x->range.start, PAGE_SIZE);
+
+		if (!(x->flags & VFIO_PCI_EXCLUDE_MMAP))
+			continue;
+		if (hole > pos) {
+			sparse->areas[i].offset = pos;
+			sparse->areas[i++].size = hole - pos;
+		}
+		pos = max(pos, ALIGN(x->range.end + 1, PAGE_SIZE));
+	}
+	if (pos < bar_len) {
+		sparse->areas[i].offset = pos;
+		sparse->areas[i++].size = bar_len - pos;
+	}
+
+	sparse->header.id = VFIO_REGION_INFO_CAP_SPARSE_MMAP;
+	sparse->header.version = 1;
+	sparse->nr_areas = i;
+
+	return vfio_info_add_capability(caps, &sparse->header,
+					struct_size(sparse, areas, i));
+}
+
 int vfio_pci_core_register_dev_region(struct vfio_pci_core_device *vdev,
 				      unsigned int type, unsigned int subtype,
 				      const struct vfio_pci_regops *ops,
@@ -1147,6 +1211,10 @@ int vfio_pci_ioctl_get_region_info(struct vfio_device *core_vdev,
 				if (ret)
 					return ret;
 			}
+			ret = vfio_pci_excluded_sparse_cap(vdev, info->index,
+							   caps);
+			if (ret)
+				return ret;
 		}
 
 		break;
@@ -1840,6 +1908,10 @@ int vfio_pci_core_mmap(struct vfio_device *core_vdev, struct vm_area_struct *vma
 	if (req_start + req_len > phys_len)
 		return -EINVAL;
 
+	if (vfio_pci_bar_range_excluded(vdev, index, req_start, req_len,
+					VFIO_PCI_EXCLUDE_MMAP))
+		return -EINVAL;
+
 	/*
 	 * Ensure the BAR resource region is reserved for use.
 	 */
-- 
2.53.0

