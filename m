Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560778;
	b=pht6WyzKFKTMDV88GFFfBE3Ui5o1YV0D03eJ19JhavUPdWw3fNbQWH9lXYufgY2RcFyZ
	 pFi0KvCRcrNGnOu374/UH3MzRkv+k3gKI/P2Bu4ho4X7GSByz+pMal9fvSykK/ERc8Sbm
	 c25PM5b3cSM+a0SEwuaHoBdK74VvcDUT8UKuFvbdFEXAj05GfKmk67gMEPe8Zjhy/nwkX
	 Zdprk+VIfTyTf4dfoIgFDi1Cyflz8+Ld1ep34B2kzutTb30oHkHuWalIdwe0UklMlJ6ad
	 qg+jb6fw5OHm+ukNfMJwss/GJU54J4aP0KNcZdFcKp9J3Cb7hXiQGIY5IHzzU/9VDMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560778;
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
	bh=pX2bq5OTbIsILkwmRwZanLoSxCSh98fGELU00YpWwH8=;
	b=KLYtCk+ZXr8MHv8mIImt7ZF7dL6UqrsPU52W5kLTSuJG1NordUfFEkj0Ezu4w6szoD9P
	 PLm4YdAeSj05a5oMd/lco1G6PTCjKZwu+tuZgBnwNu36eKtwjz0EGnGGSPuuaq6IlSHew
	 n0LoTkVQFNMwnn2UWJy3EeCYZ18Z+VeNZkkRJoHPv82YjQouHIURGVaoYTWQp5oXl5DS6
	 Hz9YHVmehAwmWPESLdQbMooFGM8lkm5xTLY8H4YNqBZjLcXe3MpH8hUw4iYf3qOfCatD2
	 1wNqgDD6orn+CYIdcdphav16t8hIZ9gM0jLy+76N+0IVb6ozJga0Z4PJTH/dipn9SIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cQ6aDVzE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013035.outbound.protection.outlook.com [40.93.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C94606A683
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 12:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C94606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cQ6aDVzE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jifysFk6V8CcvD5GSeIM7iqQZqPaOl5zf1xEjyrTjjm1WT2xx7v60qoxijUQWAsnpXwnxq28rfQ8ZcfEIQyva/GEvjdAimTQ0mVnndQvt4X5IyzSXRSABfG7z+YWNjAEgsjRii7+a51gkfQqQt5KZQsuffWqXY60atYlShE3cirsCjD2L/4RFMCQaUBMHOTl5PYnk1S0vaORlpKAd0FTI856Pxy2Xhpt9bEddBer5NZ1UV4yWRc6XFVxb7ABN/fv8tQ5FpOFssRqFw9+LNes5ZdJucmOOSfgNQJpJX+e4yllJgl4e5sJnYwD3L+/Au0JYO+QWn+Plsp1kWiY7HhWbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pX2bq5OTbIsILkwmRwZanLoSxCSh98fGELU00YpWwH8=;
 b=HkrpXOpp3IPJeokLN+HvIVc/oembmEMhNrrKbvdwTXvEk4HNzZuXK0rNthw8mY2TZUI8LhZg7sZiPYhykD6mR/wakp69sH1SSou6y+hT97Xy3rf4Q+PocsjQK681CKi+FvZJRiT9wAUaVukaeixa4esLVrLfTVqae1aI5ueHmgg3cpFwrXPDenMNnLgqwIjQFHOeJTBL/twkHLdTZ+dO7ziUGVkZV0BWhRjFZJGcrHvff8mpvofExgdt4Afceny3DpH4Bo67LRWHm3SbObD4cye+bO1cXRZPc+26Fs/w+L09S/vBR017gRWAracFx83vOxc5yOPG668f74gYXIl7Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pX2bq5OTbIsILkwmRwZanLoSxCSh98fGELU00YpWwH8=;
 b=cQ6aDVzEBOvSMs89V6udU4xrnDGZqwKnErUBVQsjEehCi/MGDZie9xiyoUmDM7DWlnMfzk4vYmK+IrSjoruwsy9d0Ps3FSHmwuKv3I63VnISb8hWbTNZAODCB9Dw1AuDC4KcCzs/LTOu2GTG691b1+RDsvhB1u3asql7OSNygLedmH4NaJf2Sh77R8WGbIwB9v/u5RMmkFMyqqcQb1UQk5lOfpRFErDHDSU7zno6sb6rEAnPZMB5ngEJ3ycS7nPyJNF3Lju6BxEgGG9voSVecdeiOVla4upT9SkH55tf/gtl2tETZidroE6ZwFbfkTn7NxcgkARxlds7ekLDPF4HlA==
Received: from BN0PR08CA0009.namprd08.prod.outlook.com (2603:10b6:408:142::13)
 by CH0PR12MB8579.namprd12.prod.outlook.com (2603:10b6:610:182::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 12:39:24 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:142:cafe::95) by BN0PR08CA0009.outlook.office365.com
 (2603:10b6:408:142::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:11 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:08 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
Date: Sun, 6 Dec 2026 18:08:36 +0530
Message-ID: <20261206123843.1727988-3-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206123843.1727988-1-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|CH0PR12MB8579:EE_
X-MS-Office365-Filtering-Correlation-Id: e2fb71a7-e21a-4257-ecf9-08df5395f586
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261026121527099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	lPkPJBlRNMfIZnERQDRSjlnhG3OmoB3FmZqxqkFNYVbUYN2qr7Og3RM5a8QLHt2UU3abjhAjxWo7agZBLGAhsD4YjM6zDseXtpB5RgRv7lKtAs+cjQPAueTD48/fF4/PSS4PLvcKScIVo3xMLFSYZQhZQ+z9BnaBunsuuzIGux4318TO5kbqQIk80SJOaK79clZ9NSuFNSIL8dZXcE6w14jaTAPVeevEzIuTcAYzjIl/Vk+R7M8Sub5Gmjkn4I4D8oru+iYHAZMyTjFxX/SrjSCgYDKy5fAcmwDLI3deUfFr3lAxZhu0lDgJellU8CM4IMH0edQc8qGQCRoTwZpMnqQqx70TjfsUqWaifCrYax3v6l2MguTDl78Dx1cPuEyQZyU1RdoUQdCKHHIkTNzwYuaaOlVwhwIhJgsIe443Xe9XkjWbMt3Y3x6VjkeOi9/u8RBFsWm0Po248uRHeYzHkobSEjg1zIMH8dAYpM7d2xG73mHf/gvRRCF+NOX5xtI7h+deaSqzBc78kR8Z0nwSLOCMGdRnoCCiDF4sq3mqsK20XEYP8mbrDLPp0vKfO9PIjO4t8H3oNlVC4hxThz069hjaozdduXhI7ikAn/yZ7MRa0tJL6jMD49lHoVCn7cdn5tUXaHJU5A4XV+hayNs5SO/5171lu7IgARy0XBE24pSaCDYzyy44vgvw6WS86tnFPecarf84T+ymsTyKpu/HtA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YmlQAHfHBX8ToSfYcwjzDYpsFODph2zfrYIz48ABWOl1RyldLTGSwsZWp7PGSuhlY2w/L/iC0gdMfaPdtrvVXjw0c3p99t8n/IuMO70ddLLPJ4TTzgMP6x3qIDwTySE2XUqABfBq8kGiDAPb9DDUYzeKIsk+cDwlOKpYUlggSZPJMn7r0UnGXWrzDtVdD7lKPnB8jmvW7Nhi2IMBXEyoUaQ9GEGyEA6WimDjTG6Y/3xCOWkEBDPAgp9cjXMArthVUNAxLxb+kQwjZok3VGNzpD8FtwOCUkRNBkKRn/RTERhWg6tTVOkJVCthmnvJghXgjJ8QLpfkgzC5Fjn7fRUd+TPbRJFG3Asy89hSefk2CbFpJq7awKwK9p1lHKdqDBWhzFKUNvfMTY3m1OAg/UsOTuE2N8ZKxqSb5AxleS2R9DH9CMw09wCnM8Vn4kt6ZbwB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:24.2573
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2fb71a7-e21a-4257-ecf9-08df5395f586
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8579

From: Manish Honap <mhonap@nvidia.com>

vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
it has initialized igate and ioeventfds_lock. vfio_init_device() does
not call .release when .init fails, so the two mutexes are never
destroyed.

Destroy them before returning the error.

Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions by default")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index fcbb2da860e2..92887de0c83c 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -2181,12 +2181,17 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
 	INIT_LIST_HEAD(&vdev->sriov_pfs_item);
 	ret = pcim_p2pdma_init(vdev->pdev);
 	if (ret && ret != -EOPNOTSUPP)
-		return ret;
+		goto err_destroy;
 	INIT_LIST_HEAD(&vdev->dmabufs);
 	init_rwsem(&vdev->memory_lock);
 	xa_init(&vdev->ctx);
 
 	return 0;
+
+err_destroy:
+	mutex_destroy(&vdev->ioeventfds_lock);
+	mutex_destroy(&vdev->igate);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
 
-- 
2.53.0

