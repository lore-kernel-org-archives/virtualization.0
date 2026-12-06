Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560769;
	b=SZpZ1LVSwxCDRyMYmxt4tjLLev/49UV5LQVOf+E3tEaZkKWqoGKBvAoL+YfBb4cyoqbP
	 qBwBI0is4+9CBkxg95ecocBrRAFPsrRobYQV8tq9vLr2swHqSvkCbLHr9bHJFKS/T5/lF
	 EIlM9Glqp04gWJ1FEDlTdzPi7SqVr86EwkRCw0FZqInnmh8vfgjfRrSb62UCqbVLh9IHn
	 wtpDRgQqDPe8aNWuo0Ac2+nJFjSe9kkWWykcFFqjWtqZH8dHvYeIQDtjYnDAPrizoHcoN
	 MlEqyWoASn3E4veF6DmUQhR0nnHUYOGc4F38tJXv7npBgOrlEPKUOYoj2q9q4nberMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560769;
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
	bh=cBJLujhvOBEQ5GBVOSVIUSNXXZwY+p0eQhxoDMLISy0=;
	b=xox/gQaKr5D7QoOfzj1p8Bw+V5Cz5e1neskwH7OrE0wGwcQgqHkZDjAZUOrYx/sD3WzI
	 BW0hl+BmfGDuy2hAyPjdvMnmlDQqvo2PFp0NmC6LbUEJn8uGSjWWsmMI0x+CqungD+uIa
	 kJj0ahlQXEBoxFKyHt4+5nqo6NhmY6KSfudfs5TXvRzxtDTGB6ghQKXL4urQcLGEiVUbw
	 FOQP4tgGFBpvh4J6cOu/8UMh8LIT2L6TxtiwAXvIkSKT0vgmyCxQzUwVqd0XzmHGQUjEb
	 Wk31Xqtic+P53r51Z3B58A8uXizUJUyH3QX3a5to2ioNfypZ9zVFcbsPJy/cCturO5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Gpwxv7/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.61
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010061.outbound.protection.outlook.com [52.101.61.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22C6606A339
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 12:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22C6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gpwxv7/5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ge57308qmhhhySNmN2UiNnDjq++5/6UHaMY9AP+kYQ9vi/+uwIJqF4aBZJrGEFdYSm9qzYHQNV19EvXv0ftR39MfF0N8PJxl5H1VZGXpULAjecdgvN5RmX/9/wCtVYKjwO6vJSMtzbM5XlvNeFkuNxTFBA94RICAoHY2p8CF/KB9cmQDmY96PjHlhN4HdVVosrGlm7hy8QSAqMG60zdsKqwSVeV/1l0YCeUye3Yb01ZCdoDgQTyC23zBWdSy3nxSfCEo00I2rYSs0EPvRnyAwOMfbQf7AXWOeb1vcqjOcrSZxJaxLBX36gKBSN+EOpi9iP606WEiJ7ZzbWSTEysjRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cBJLujhvOBEQ5GBVOSVIUSNXXZwY+p0eQhxoDMLISy0=;
 b=wkwQo+jx8d14MH/Y/8/MSDc9AMRMQDaTmAZBAW2iqnUMQ5k6/W2UH5EhRaxo7wd3fHyU6JqMhbSfwFFRF24fdj67IAsFWC3EJilwBIjMK0PIovym60Q+r/Q5XVqhQECqUy2RQQvFfdD1pq6JGc01RY9oLA7kLgFuypL/tQB1Kl1i0gWOHn6506gmoefur11cTVgNcPLT3iIeBrHtW2webtJsXXuXKY6I650YO385UNyx7PQCAR0VC5A+c+57dEGBAbQS+8BWOBye0Dm0TmCAaja9hbG75lI4syWgC8vOWq9lqXV+Z3CQswzsYubCpy5ETzlUrjxWnvnX0vjn8kUUYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cBJLujhvOBEQ5GBVOSVIUSNXXZwY+p0eQhxoDMLISy0=;
 b=Gpwxv7/5FvokWYDQgbVtnY04yeVyMUUFSqNPLZYw3lVyFwQc0fLRit70O2r9ogCaG6feeR6Xv5Cg3Kr7WpSsHfnNtqiuacZRdRdYxvbOvZvCgG74mu2gScTJekSWqFjuAajXnLLh0WKSgNaBIpQi7pBkVjUBe3x3MK2HSat2wGbHFrDQHXsrukSBoVvLJTG4ol6fPSlbi+XPvuw4fNDB9AeZTpjOS+mqjRN3voK29AVCznTJRP/Z1WcoRPoUDM5OClTnd/JSH6UM+QCQk08AK6+xIj13Imp8SVl5GMGzeLrba1RvZwiLhtdS7ZZIooliIbEc4+MihgbGLXdobyFUrA==
Received: from BN0PR08CA0015.namprd08.prod.outlook.com (2603:10b6:408:142::31)
 by IA0PR12MB7675.namprd12.prod.outlook.com (2603:10b6:208:433::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:22 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:142:cafe::73) by BN0PR08CA0015.outlook.office365.com
 (2603:10b6:408:142::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:07 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:04 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when legacy I/O setup fails
Date: Sun, 6 Dec 2026 18:08:35 +0530
Message-ID: <20261206123843.1727988-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|IA0PR12MB7675:EE_
X-MS-Office365-Filtering-Correlation-Id: f9c97628-e504-46a6-0d56-08df5395f407
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Agj8KVdX85RTYu5oKh5ipKaOz+EfA3v0CWtyFSxywvfdhE06S63m6QzFlIoUSODqSkADviHbf/Bp3LZFEfQeuMWAI1gSaReCCcvMT7PuazANpSIIiQVX8HfXwHK7XGCDtazbYb9DCawJYysNL1sryCdALo6/dZ2JGhh6uH1SeTTnYVJXiqheT++UV1pTjqK44N6ZcQtFevqwaxHb29dm5OwALA/kAnGfWG/KMFpoYc+Ym+iHiRpwqBBfN0mZAawDI6+5jMgko5hyZUJ9HAfufGBwFW3WrNZJ/MvrrnIg5HsQ3LEntMhczswFa+ptiAy8iFLiFreV0AmIbMOiB/ZpULahPz2xV5mVIU4lWVXssYPW1INxSQldNr7pRzQ+o1EGpfBO2KuF58RC/E9q4QJrgxBeEUDHGn+O+fqt7/OfQhVZDhfE+lmbjiqjledM9DxOPSFdplzaJolYrSnkYGjsDJy9HLSkdIX1s8Y4bTONU8Afd8Zj3CfwAOJiI4eA9OAFilrlRwXWplGg37V24moBVdHG8dlycfFibcdaO4ffnKN+MpnyaCNCs5kkaW0kU52cUQ0NBnTdX4bv+YN0W+STu72waHXY0HDjTkCC6CfBjGBkwK6edpnDZ1rEhAqNYTAwBlj3RYk2OX1qS3HI+gRXsVBw2yPMr82cXO9RnkhE3y308wTKplyt+pNFQX+72Yb832euYniRwbmXwqix400npg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yxgv9xVSCxygiK3ugQKNOugygicBbWCueU2tcqITCqwjbzuUdcYhr2f2t7uTH6ZqWIHZDAEerP23pm/UrQagN/syBOLi5KbECphkpcFWhLg1SHdn3bek2ht75v+NGiZjw/O2/NzBtXf1AYs+d3ntHDdNACSu2HIvRBXSIueQxUwU5FqTkGf/ok+0CgRb23THRT/ku6YhT955aZdzLpstsnzupNCpTPq3G7nHSiob3ZnQO3iz6CAJKhz2itA/YRa/o0g6kJmWlRgAdVHin8it1FF5w8ePJLvCwKsra1uBtmnNZz6ail12C3fNJEGDpzjMxGUoMYjuRQ3Zfp2d/wzIIcu4knlgm/Z0u5vuQaM9jkKvlXKcXBXTIfYUdRrKch+5DpqF6lqI50u4sjiiq/wMmAk5l+c/zG4rZs/vaSw9XbvuU+j/FTgERpf56/8dydMw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:21.7336
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f9c97628-e504-46a6-0d56-08df5395f407
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7675

From: Manish Honap <mhonap@nvidia.com>

virtiovf_pci_init_device() returns the error of
virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
vfio_init_device() does not call .release when .init fails, so the
mutexes vfio_pci_core_init_dev() initialized are never destroyed.

Call vfio_pci_core_release_dev() on that error.

Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over virtio devices")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/virtio/main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
index 123ff5193812..f1ca774889f8 100644
--- a/drivers/vfio/pci/virtio/main.c
+++ b/drivers/vfio/pci/virtio/main.c
@@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
 	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
 	 * only when legacy I/O is supported. Now, let's initialize it.
 	 */
-	return virtiovf_init_legacy_io(virtvdev);
+	ret = virtiovf_init_legacy_io(virtvdev);
+	if (ret)
+		vfio_pci_core_release_dev(core_vdev);
+	return ret;
 }
 #endif
 
-- 
2.53.0

