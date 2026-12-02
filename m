Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223911;
	b=ETAGhzMw+CLXTiFSfUASy7XYFZZXBbihDXMjPERaRqP1WnL6VxIt8c4Lki39qQuh1999
	 3dT1cvKgEfGfvpKBp5XyT9fcRR7oCYoDQJ5mOSXOHb57yoMQ+NCL+4gkIKZp2PoCxay+a
	 aEwTcFrnmYHGg4cjmoDPQYf9Kpf35TKWrmwmnfw2vGDtrxfGzMzyuybPMS0ZoSfBh1mg7
	 nr6ezLDRMJ67TiTuFPl3DHxXe9i4OXXLD2CxU1FySbvqlCTs0GN898uLFHOK8JPJ7DZAR
	 7ZYfwkWhnJO6Rj3wNWaWRM7+3psLEzLR6rYBQZeLAYJTkEKc3czea7x5xjpJvzKN4gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223911;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5cQsEwsTgONXg/7wO72r/r+dAwFB3qF/xkyPDZvhKlw=;
	b=3fK4W9ivoJEQIbz3yPMroJ6vRvh9KQJAxGZU/SXhGu8SLSZW/l0IeDYhHq70cefvLGGM
	 xLRMfIazOKTxSLh25pJEV8iTnInSiZdlgVAgr4/ccmoXLQ/hDaTHeZyJTXY3DiSQdEeFM
	 nfKd6s+vKnMcv5EjO0mPLV/I07k7mXOOdz/SZUb1tFTiSv4QGkLkAzQbFzOTgsqe6ym1D
	 dJe2Vd+oFUpT9+0LEH2pNOkbqZOAGPxguActQ/b5XktAU4sjxru3W+edqRKKo70AMnco5
	 o1PA3/OiKB7LOq6nqaK3QnCPRF1ompHANrSfzZIjwvbd9p0eIdTgFvbgB2EsTa46vEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SmvFqCTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012009.outbound.protection.outlook.com [40.93.195.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659D606A686
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E659D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SmvFqCTb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FMS+oXuULOTWG/o/+SldclAaC0wAxE2asx5TzhuJ4dGRdBCTxZpuTkDvTuFBmaPmLtFIXYqX24H9pOZ8bJlOmOuvTK+3kvloDnIt22Cx5zv5aCWiO0SkvcUGAsWBJqhfyDOK56b9eLKMJ2pHrXdTnRM3xkgczZZDVaKEHZEN3wlLw6k23PUn4+N41Aal8ePmLT8+uKGbIOBAGcrMIz1qUATw5J3KT6b4BUOhgNJ9Qo5W00VKAmCjpPvCqDb6iVJ9BKzxK8U7CyXZHv3P0pAtfFVIOzyseVG3nVtdLgPLoQ21b0tiu0DunaEfhE0lwxegEGzbC4Nd8sXwQXYHAoyMyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5cQsEwsTgONXg/7wO72r/r+dAwFB3qF/xkyPDZvhKlw=;
 b=Ao/mk6c1ydDHo3yKpIoFT/bnJfiAoLydV1EFMn+7tVyqLuMI91/w2J9qx4Ieutywo0SeZQuhHmmLYU07Oj1AEs8ej0trguXXCHp0DKifZ5FESI7Y06m49iVxzh+qqHjnR7ImmHqb8dGV6V8+fx2w3DBxQFpdcmhkeEFLaMBzdrE6kVNJRG3u8XnqjwA3IW7RYUZjfAj9HVDpB4qe1MfXwhbYbdUkKUvnB68FNkXtSRHH1rKOjWdlA/vT53LLZ5EKDXM8tZKgbg0sF9Q4z0BkGnremAHc5+WYGx7kUu4mqQfjOehkbbOA94zsN8IoyR4yimHMK4Pu6WKTPzj3jhsLzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5cQsEwsTgONXg/7wO72r/r+dAwFB3qF/xkyPDZvhKlw=;
 b=SmvFqCTbsUqtDDPbaaKPKVZuqoN3DWqSMs0faoXGQZKCu/8Uplmtc9ccKQukatPpHHTEfdMKd5spumcuwa8C+oI3zx0lIhmeeczpAZWf9+sK+HdNTMtVa1R2dJlXXaOznjMuWmXcfS9lZBxPMgGvnAt6zO0zvdpK+jfbmAXmXki1eBsYRzmdNJRJLBfjAXUSihXWM3RLKjk/t+SnoY5G/ekmUm9OdcKaeC+pi96fVscVlIlU7Hq1zHpdjvy3LVvZFe/5/X6Ya5TeY3cJHbgzJjqMxo4yenk66jTJXyNR5uchTh0RcYsaKunOvbXRphL1kgQlj0Da+J3w3+P/woBhfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:06 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:06 +0000
From: Shahar Shitrit <shshitrit@nvidia.com>
To: netdev@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	pabeni@redhat.com
Cc: virtualization@lists.linux.dev,
	parav@nvidia.com,
	shshitrit@nvidia.com,
	yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	kuba@kernel.org,
	andrew+netdev@lunn.ch,
	edumazet@google.com,
	danielj@nvidia.com
Subject: [PATCH net-next v24 02/14] virtio_pci: Fix sleeping under spinlock in admin command path
Date: Wed,  2 Dec 2026 17:04:50 +0200
Message-ID: <20261202150502.3350030-3-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261202150502.3350030-1-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To BL0PR12MB5505.namprd12.prod.outlook.com
 (2603:10b6:208:1ce::7)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|MN2PR12MB4143:EE_
X-MS-Office365-Filtering-Correlation-Id: 34bf4f32-3ae5-4589-26f5-08df5085a649
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	sO93PaGeO6F/Pcs59CFoCfvcuNRZ3ZY8dXN31Qm0dFDPix/3nn7N3ykqYLwYhaQ65egva09D+SCXpQ2TZ3CClinfg7fe5fpE5koAQ8jcVkxXDsl0QFV5+E9tdZMiBTiG3hkBQ01hEzcpeyqBepslmct6YPCuUCi5fNeeVSp8ER5viwxAhFWOM96Wmgcw+owZJxpxbCLldmFh8PgZVvn2vV/ASjkKSI20L5aJItAvellGBEK+45s/TqppLekznp8zQWRIwJVj1a6jNRXZp7Fu+NwJPun1UUdu2asquHgCZy1Waaf0/xuW2PHQGOCfXHX9BpaaEveg61A917LrEPZ/0cbghI/MJHCrdCmojXEqw+bpxJZFCzNi6uBxx+3ur5/tw1A2SJqt5GU/gUZwAqmrRXQoR9ks+b8QM61Q4ZWIW1gRxn6FL58T1WNsmvCpJOBWxRznAAUdcx30j2sDEGSRzwMADar/s5PMq0FYGdx+iIkFpsvK9QHrVqOz6DbHgZ2iiy0Eqd7aI5a2IfI8eCdBI1H/eosZJIzyd4uAaGcy1TAwjlmWZKuzoXviJwzRjbDc6mqV/YSm1StP295BbCqAeCS9nHSepAptpkrcDpfNhz2ZX22LmnEk/CxPIGARWbOHXeWDVOKQb6zXuGp6/RNjtvp5Cr1XZf0TZ38dOTz45Ow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E29B5as88Oqi7C/cFD4OfACpjOY9IKsn+WSzQGabNCzYq21d9PwcCMty/2vj?=
 =?us-ascii?Q?xOjN2iLanKMTlIxJmvgrlK7tRc0uIv6cM7qizfn0EQJxTAJER317NfYKhWDj?=
 =?us-ascii?Q?KBV46Xpa600nmq8jlsm1I39SxV9FOOvCeEcGwiJQiyJRLq29dWQPvAFHWQbS?=
 =?us-ascii?Q?jIMS9Ms0frjaYQRbj+HiCXNC7zJ3DZaZ5NpvplkgNc0Vwju3TW5hMH1IM9gP?=
 =?us-ascii?Q?/sNqloy8c00l9wfs7xrrdLgKuYm4xq/6blsLPQ97KJoEZqB29cjzoj7Cd1Hd?=
 =?us-ascii?Q?37lviMZociAMrIo4N+gzEFo9oXVNO1fKFl8IHcUYMMxq75i9PkuJfB2BqXgk?=
 =?us-ascii?Q?68WLvz+aKIBea7brVdadOAh/EA0SazFMJUaa7vCBMeuHoVJXRHCW5c28LCeO?=
 =?us-ascii?Q?y6bZNZVIkZa6gvmAsoUP4mEvzuTe+7X4xxyGVQr4h1sdl31bDz2oH721d5g0?=
 =?us-ascii?Q?c1xtk7xITb8pHhVHZQqlqPvqWVoRiRqvCmBB3Hq/+SnkYG7xjHvn5clwF4EB?=
 =?us-ascii?Q?w4UfYyLr0BfYQnrY3MO+Fq3IzBcYbGJ7s+sVcfeLczUiXvG6OEKI4Cg6JXNN?=
 =?us-ascii?Q?SjItz02dvXRUsQSJH+FViktz00KsHRuNvrhXMtpg8UOqUfXMf4bGHvNCwG6T?=
 =?us-ascii?Q?UXL1/ebQyfzXjWcyDMXnEVqaZbwWe7OjmG3Aa2LIRX2XKC5D19aKm5FqXjhu?=
 =?us-ascii?Q?DhoU3l/FCL/9Wy79Hirk/T19y5E1p3SnWbMKU8ks9C6KiCLUEYNy1hHlHFTw?=
 =?us-ascii?Q?lE/uk2eEhWx9LRUNlLn/38C5vpjwP4cCP0u5Fb4ThVTy8k+UdEJH2MuW65al?=
 =?us-ascii?Q?L73JDbtsmkgHOsE4Oc4Urm5AKToIPy/EXtI0jcjNlx26TX7NVJnkJ2E6tQi+?=
 =?us-ascii?Q?LZpoFPoci1X++BfKyGLa46yAxS1MxDkC5nezesYeQvS/vIlm+RCvjhhc1NRh?=
 =?us-ascii?Q?XOq9Fasp2Is53NV/3wII5j5HB0R6GOuJGVdW9LFW1/zbSmCJR5+QmTZrGRrP?=
 =?us-ascii?Q?ANN5dxTXcnw6LEr8zUA5WaayMgwQj2xSzdIN9ayicqYLwqn/67D/9DKLCDml?=
 =?us-ascii?Q?duW4JJA06id0cwDMXrLzSOivFLlTnc0FeTLIuft31M2SWw9DMBydAyTYuM2b?=
 =?us-ascii?Q?/BB+aHiS0qhRzNsOYcizEq1hcZTybTvJPnM7HJTtvXgrPPVxQ5Ag2pS+btlL?=
 =?us-ascii?Q?eeB3jZW9z1aOz4qalcUN2jbRhSSZiyac192Xh1g2cvRkFTajN6Q8fzfmuMtg?=
 =?us-ascii?Q?HYlfQtB/ytEXz4QN8OSwdm8azW1j4HpnrF0Rn4ahILcGDZdpyW/fvQcVqZ0n?=
 =?us-ascii?Q?Th9UOtX5X2PGUrKrPAaaPMAjtX6oezM9+ZuhOjDJGNIqLSovlW0AQ+P2Khp1?=
 =?us-ascii?Q?VB/QTcwl7vD/wDSfiPzOoWZXkjht9uzlQ/fgCojHFI+NJGSEJhFQZ0kGsUeL?=
 =?us-ascii?Q?dM1C7YbD93F+3ozsG5VKfOcySx1sMF1RAFklcNQKNG7dQXtApekdiIrVsVxA?=
 =?us-ascii?Q?HbV71G9iiJqlKMuCBda4CkZOx0xnccc+T6KXeGDNrksiYxPidYfxKgymUgqN?=
 =?us-ascii?Q?EvlWXzQZph6iqEilg6CW1HuGRkJPhdqQEuxfmmgX5HNOdd4JswEfxXjveg67?=
 =?us-ascii?Q?4Pormnpo7GIDg8W5NhCSWQXFuJY+GSAVTkHCJtN2Zc2OSpQXl43Wsh296Fzw?=
 =?us-ascii?Q?6jjxNxKUMIs1sqoxHs/U+W0lw8ChiL1jw8tnbnqtd6JmzOoGuCCwcsXZvhnJ?=
 =?us-ascii?Q?xmjkTZG1CA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34bf4f32-3ae5-4589-26f5-08df5085a649
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:06.1898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z+9vyW8d28z9lARAPwyH3GoEobxsnwPt4ucDVwXiSPEzNIsDoJXJrR4afcrn4whgberLqtn5UOklFck+jRmrig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

virtqueue_exec_admin_cmd() calls virtqueue_add_sgs() with GFP_KERNEL
while holding a spinlock with interrupts disabled. GFP_KERNEL allocations
can sleep, which is illegal in atomic context.

This is reachable today: when the device negotiates
VIRTIO_RING_F_INDIRECT_DESC, an admin command with more than one
scatterlist entry makes virtqueue_add_split() call kmalloc(GFP_KERNEL)
via alloc_indirect_split(), under the spinlock.

The next commit exposes vp_modern_admin_cmd_exec() through
virtio_config_ops, which makes the path available to more callers.

Fix this by replacing the spinlock with a mutex, which allows GFP_KERNEL
to sleep as needed. Since the virtqueue done callback runs in interrupt
context and cannot take a mutex, defer its work to a work item that runs
in process context.

Fixes: 4c3b54af907e ("virtio_pci_modern: use completion instead of busy loop to wait on admin cmd result")
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/virtio/virtio_pci_common.c |  3 +++
 drivers/virtio/virtio_pci_common.h |  5 +++-
 drivers/virtio/virtio_pci_modern.c | 40 +++++++++++++++++++++---------
 3 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f37050..0a15b9332c474 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -264,6 +264,9 @@ static void vp_del_vq(struct virtqueue *vq, struct virtio_pci_vq_info *info)
 		spin_unlock_irqrestore(&vp_dev->lock, flags);
 	}
 
+	if (vp_is_avq(vq->vdev, vq->index))
+		cancel_work_sync(&vp_dev->admin_vq.work);
+
 	vp_dev->del_vq(info);
 	kfree(info);
 }
diff --git a/drivers/virtio/virtio_pci_common.h b/drivers/virtio/virtio_pci_common.h
index b8b8da9d0bab0..e4f674ff42ab3 100644
--- a/drivers/virtio/virtio_pci_common.h
+++ b/drivers/virtio/virtio_pci_common.h
@@ -30,6 +30,7 @@
 #include <linux/highmem.h>
 #include <linux/spinlock.h>
 #include <linux/mutex.h>
+#include <linux/workqueue.h>
 
 struct virtio_pci_vq_info {
 	/* the actual virtqueue */
@@ -49,7 +50,9 @@ struct virtio_pci_admin_vq {
 	/* Virtqueue info associated with this admin queue. */
 	struct virtio_pci_vq_info *info;
 	/* Protects virtqueue access. */
-	spinlock_t lock;
+	struct mutex lock;
+	/* Admin command completion work. */
+	struct work_struct work;
 	u64 supported_cmds;
 	u8 max_dev_parts_objects;
 	struct ida dev_parts_ida;
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 3a97d0471dd27..d5ab2c11d0842 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -47,13 +47,22 @@ static int vp_avq_index(struct virtio_device *vdev, u16 *index, u16 *num)
 void vp_modern_avq_done(struct virtqueue *vq)
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vq->vdev);
-	struct virtio_pci_admin_vq *admin_vq = &vp_dev->admin_vq;
+
+	schedule_work(&vp_dev->admin_vq.work);
+}
+
+static void vp_modern_avq_work(struct work_struct *work)
+{
 	unsigned int status_size = sizeof(struct virtio_admin_cmd_status);
+	struct virtio_pci_admin_vq *admin_vq =
+		container_of(work, struct virtio_pci_admin_vq, work);
 	struct virtio_admin_cmd *cmd;
-	unsigned long flags;
+	struct virtqueue *vq;
 	unsigned int len;
 
-	spin_lock_irqsave(&admin_vq->lock, flags);
+	vq = admin_vq->info->vq;
+
+	mutex_lock(&admin_vq->lock);
 	do {
 		virtqueue_disable_cb(vq);
 		while ((cmd = virtqueue_get_buf(vq, &len))) {
@@ -71,7 +80,7 @@ void vp_modern_avq_done(struct virtqueue *vq)
 			complete(&cmd->completion);
 		}
 	} while (!virtqueue_enable_cb(vq));
-	spin_unlock_irqrestore(&admin_vq->lock, flags);
+	mutex_unlock(&admin_vq->lock);
 }
 
 static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
@@ -82,7 +91,6 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 				    struct virtio_admin_cmd *cmd)
 {
 	struct virtqueue *vq;
-	unsigned long flags;
 	int ret;
 
 	vq = admin_vq->info->vq;
@@ -100,26 +108,26 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	if (virtqueue_is_broken(vq))
 		return -EIO;
 
-	spin_lock_irqsave(&admin_vq->lock, flags);
+	mutex_lock(&admin_vq->lock);
 	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
 	if (ret < 0) {
 		if (ret == -ENOSPC) {
-			spin_unlock_irqrestore(&admin_vq->lock, flags);
-			cpu_relax();
+			mutex_unlock(&admin_vq->lock);
+			cond_resched();
 			goto again;
 		}
 		goto unlock_err;
 	}
 	if (!virtqueue_kick(vq))
 		goto unlock_err;
-	spin_unlock_irqrestore(&admin_vq->lock, flags);
+	mutex_unlock(&admin_vq->lock);
 
 	wait_for_completion(&cmd->completion);
 
 	return cmd->ret;
 
 unlock_err:
-	spin_unlock_irqrestore(&admin_vq->lock, flags);
+	mutex_unlock(&admin_vq->lock);
 	return -EIO;
 }
 
@@ -344,20 +352,27 @@ static void vp_modern_avq_activate(struct virtio_device *vdev)
 static void vp_modern_avq_cleanup(struct virtio_device *vdev)
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
+	struct virtio_pci_admin_vq *admin_vq;
 	struct virtio_admin_cmd *cmd;
 	struct virtqueue *vq;
 
+	admin_vq = &vp_dev->admin_vq;
+
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
 		return;
 
-	vq = vp_dev->admin_vq.info->vq;
+	vq = admin_vq->info->vq;
 	if (!vq)
 		return;
 
+	cancel_work_sync(&admin_vq->work);
+
+	mutex_lock(&admin_vq->lock);
 	while ((cmd = virtqueue_detach_unused_buf(vq))) {
 		cmd->ret = -EIO;
 		complete(&cmd->completion);
 	}
+	mutex_unlock(&admin_vq->lock);
 }
 
 static void vp_modern_del_vqs(struct virtio_device *vdev)
@@ -1285,8 +1300,9 @@ int virtio_pci_modern_probe(struct virtio_pci_device *vp_dev)
 	vp_dev->avq_index = vp_avq_index;
 	vp_dev->isr = mdev->isr;
 	vp_dev->vdev.id = mdev->id;
+	mutex_init(&vp_dev->admin_vq.lock);
+	INIT_WORK(&vp_dev->admin_vq.work, vp_modern_avq_work);
 
-	spin_lock_init(&vp_dev->admin_vq.lock);
 	return 0;
 }
 
-- 
2.49.0

