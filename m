Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188238;
	b=ib0atAMxN4MCgTTQdjEJDUlM9N+7IFKOnFhD3YzLO9Zu8+763SAbCGl8ClGseABL6G9T
	 gpSQ8o0qU/H+cfEuQgzMq06RCs4zr7fA0mDdD7K6+SXQfISOIXR5A88Cq1RiUJ7aoV9gX
	 PL+I8G+HoDgdCoRGyh/6Czu26E9IYG1XLLhlJd+j0mz9KC0gkHhrs1JqStccxQ/5ACH9A
	 r7J12Hufz/utFtlKy8jwXYEx4mpoK7kYbNJx0cAJgm/CX+eeTlce2IqQV2R2CUksYZr6E
	 Rc9uAUT/baZRPkAZodp4YC912SHvbVtKAuPFneB+s4amQeYVmR/eeXZbX3mOzegH0Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188238;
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
	bh=cP4lDQX9Q4WmR4Vp+PUFcrTK2umRwIPk5fpcWSOAe8c=;
	b=30T8CFMbvjetyMeeyUV2IvjNm98zj3wogTW5/Ywh4dOHvpeB2fg9gpVlsJ1USzmi1Rnk
	 SdvP0L6N02K58DK5BwIRnza5shhlyE+fk1MwO/YtSRj1Nkq+XZjzJSiPaLCTmuc0gwHII
	 hcH5M6VoXU0FgSkt5oAPlHnfVgHP6/M5oXquyLPkm5JgjD6opi265YO5acDszdYGWAegd
	 8cv2/cFpeiZ7hGJXX8YU66Vp857LeaB9gLzFHiuKH67EdKWhvC+eL88o8lDcgLttbm1sd
	 mMuQoZgG2T0MtkrZsiFbMBv1hmaf/QREJSYhrdP/FCJDNnDzGsJhTCV08dvewYCVa/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NIDQc6bX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D55606A330
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 18:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D55606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NIDQc6bX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yw+nrSNee38e9RQq/ro+4QZKPfRk7qLDmQN+w42dS2M/0swTfvl10jgUr2ujt0AV6Jzc14ShNelAm9LUJy4+P+u8bwMusQiNo9W8TJI8BPGwqXLUy6/K3zxSpY6TUdeEVtfDyu79/lfGUh2ExR4Sw/O6QdZfGPgvbO+1vEatQvOqo1zP26l/gPcEYkGnS4O2dUB1sJ1qg0dGGC3pbcnpzoFL8BbAnB6VwDjkgsM2RYddqkTQfNDFqRkZBmRvCqwDhVF5z/IgllEdgNFXoeRK12XkOrNU8jwrdtqi0+4ftHVL18ErWzH30oNZm/Yl6V0peZNR92nEfTBjmaOJ27HTBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cP4lDQX9Q4WmR4Vp+PUFcrTK2umRwIPk5fpcWSOAe8c=;
 b=Ri9BtiU20VWthGgyn1tB7tS8eJlfNmxfoYhlqbVRAc+gU18ffvq/FDbWgPb+yMtUl6fYxWOyoWIADfAIed+Jy+uraNtk0ULaVjLBKkVCRbZ9Z1E9G5iTvojXKy46mYl8aQaM+Gaw2c77FRvrKi5y/2VbxMMAsgZ2QX+syTEfAv+BOJ7kFnHFPHpJG37zRU9tAEYO7mtx+GDQmg1Q9gR7efeMycoRmdCY+13WQ0Z9cTq5w/vf1FrnDIU0TC0d8KnL1ecw7LW4QQqKx2R35X4IaAPkZA1bxAY569kM/7F88MbEi0niJLG6tmOdxVDZZqc9uNt3lDrNvf1mmLsrqektAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cP4lDQX9Q4WmR4Vp+PUFcrTK2umRwIPk5fpcWSOAe8c=;
 b=NIDQc6bXw6Spj/5iLqna3EQzhrD31VcB2o5wP67YCoI39/dRQ63wDJ5fOS6kGBbYxwISwZD2nmfJ2HiSU0ZnWr9ZhAFi/eyGjHMAAXIhaOKEa8UeeEkPOGiEfMat4uWM3vARpj972B59u1zKO8z9S+AMsvFlCtrZAw9n4zwHjCFc403iGsyh9EYkLFf7qyjudpbu1dXoV/82ka3eRDx2iFh3HCpZJFQuVf2YiWX1WYbQP2k7fccTngSb7XYsyMFgytH9E+zCt7Fx9P1v/8WqFxLep7ZG8DQgblSs02n7OyIa3gfpMhVANVvYR9HxVgYWcxVC+MkNQYLeYENwt6ubIQ==
Received: from CH0PR03CA0283.namprd03.prod.outlook.com (2603:10b6:610:e6::18)
 by CH3PR12MB7594.namprd12.prod.outlook.com (2603:10b6:610:140::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 18:57:11 +0000
Received: from BN7PEPF000000A5.namprd05.prod.outlook.com
 (2603:10b6:610:e6:cafe::3b) by CH0PR03CA0283.outlook.office365.com
 (2603:10b6:610:e6::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:57:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000A5.mail.protection.outlook.com (10.167.245.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:57:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:56 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:52 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
	<sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
	<mhonap@nvidia.com>, Alex Williamson <alex@shazbot.org>
Subject: [PATCH v3 9/9] vfio/pci: Refuse ioeventfds over write-excluded ranges
Date: Mon, 14 Dec 2026 00:25:57 +0530
Message-ID: <20261213185557.4160807-10-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A5:EE_|CH3PR12MB7594:EE_
X-MS-Office365-Filtering-Correlation-Id: c114b6a1-9064-4537-e81a-08df594ae516
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|7416014|36860700016|1800799024|56012099006|11063799006|22082099003|18002099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L+CYzISaHX1l6fCMzM9ttgexhHccmmRGF+q6r86OQi9b/8EGs0gnacKXwKg0/Q2PZ++6LhDC9QDcgoXvSWrMceNmkUpfJyo4AzBMspPirVjMFi5TZethQi1fr6VKzMBNy29RxOwcdaMtCDkzi6uX0J/7BGJkh0qnByeuJ3EelXxAViGRjUieGOoBQ+1WO9wkrhyw/T/35YmvuIQbFpuiNLIISGN8JJL/S+9Vn3T8gSzFXda5OEzJ1MkHygwWKmKe5DBS8AZR8HoElauaJV/RQb1YiV6rHSivWy38MJhkimauuQDMPjFpshpGd5mEd4ABGFmDTRCX7w8gI6E2zr57wO6c+QPbUX0Gg1c5H+NkUt7iIGtpo/kNjgF3QuL5+OlS2o2+lJiRorNowRaIIH5N3XZUR103PlTtUBvLxsnCSRLa+an3lMc+pNf1M7LMMsuvdC9lZXvaXIW7eW5xiNKJlkEj+CeojziRvLCvfwB9bIQ/JqEN800c06Qbqw974SLRztYfKuyDbV4++2/rpN+1b/UC7WC4DwtJJPjySXYz6hnhtNrbXlzJICiWOzrDAy5uW2240aURxsjWlctiA9zqG6+ulYExuP2aTLkSluKbMMgjsASuMJeo9szhmVaGQ+f1A9eYwbu8z749Ned1kPUMSHaApixNM/Thu0wXQXb022fsVTLaR2H5ThARmglOKmhSe+Fl2BMCbqcr8qZi82bXNA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(36860700016)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uGKekrx3wBp2Ui5/T6NGnJxwI8/b/dZCuWn0zOofzYfkZ7iDJjILXD67yQHI6LnQBQztuzu8vyvUw0oHJjhBZsVVG8PtB6C5BKAl+0UMSL5tWTfk8xmJrGw/G1J/29HxiBkMRb85LXTl+BmnMqUtRa2aPfgJO5gquJrEX11VgC2nf+uLFezc7mtGQuqLI+TomhVXw8cN7rztzKX/aYa3IMldMkrVI1WZn0lFL5wp842k15enA3VOVDDWxAjA2OPMH0jw4FKIM8sAdDpVq15lnfx0zX6rSqF5PGsj7q7ckXQkAWzJb5BkhMGnhJQNLPjvU7JDlVJvZ/w7VMC7iDgaSsmTWs7hyTvVeUlRFP/48oFR7DIo+D8RgUJzY5O1KtHiCK4Or/783RlAw0NwjeiBKu1n7vWnlUEQwDQRYDbBYpzc3Emsu47NEwV7fYkx/sp7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:57:11.3592
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c114b6a1-9064-4537-e81a-08df594ae516
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7594

From: Manish Honap <mhonap@nvidia.com>

An ioeventfd writes the BAR directly when it fires, and it does not
check the excluded ranges that vfio_pci_bar_rw() checks. Refuse one
that overlaps a range excluded from write with -EINVAL. This replaces
the open-coded MSI-X test. Remove the msix_offset and msix_size as
those are not read anymore.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c |  2 --
 drivers/vfio/pci/vfio_pci_rdwr.c | 20 ++++++++++++++++----
 include/linux/vfio_pci_core.h    |  2 --
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 79def4c7b253..065973fd99f7 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -2248,8 +2248,6 @@ static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
 	offset = table & PCI_MSIX_TABLE_OFFSET;
 	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
 	vdev->msix_bar = bir;
-	vdev->msix_offset = offset;
-	vdev->msix_size = size;
 
 	if (bir >= PCI_STD_NUM_BARS ||
 	    offset >= pci_resource_len(pdev, bir)) {
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 1cd91cd00daf..6ff4789ecf46 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -449,6 +449,20 @@ static void vfio_pci_ioeventfd_thread(void *opaque, void *unused)
 	vfio_pci_ioeventfd_do_write(ioeventfd, ioeventfd->test_mem);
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
 int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 		       uint64_t data, int count, int fd)
 {
@@ -468,10 +482,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 	if (pos + count > pci_resource_len(pdev, bar))
 		return -EINVAL;
 
-	/* Disallow ioeventfds working around MSI-X table writes */
-	if (bar == vdev->msix_bar &&
-	    !(pos + count <= vdev->msix_offset ||
-	      pos >= vdev->msix_offset + vdev->msix_size))
+	if (vfio_pci_bar_range_excluded(vdev, bar, pos, count,
+					VFIO_PCI_EXCLUDE_WRITE))
 		return -EINVAL;
 
 	io = vfio_pci_core_get_iomap(vdev, bar);
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index d8e6dd6c6a2c..bbefe3c6af1a 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -118,8 +118,6 @@ struct vfio_pci_core_device {
 	struct vfio_pci_region	*region;
 	u8			msi_qmax;
 	u8			msix_bar;
-	u16			msix_size;
-	u32			msix_offset;
 	u32			rbar[7];
 	/* Flags only modified on setup/release - bitfield ok */
 	bool			has_dyn_msix:1;
-- 
2.53.0

