Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223910;
	b=CFf1zEy7T21mv2W71ZVzCxB5Gp7XhCdjAPQyRh9S3NiYjIupEcotaDpTS20fdZ2kE70H
	 jmFPePRXoeTKT41sgOq+jeNn8ddyhoFQ1GEqHOuIW8PjRvkBpOM1qnrWs5fEN4lVHMmfD
	 eWIi3goUJP8iGKo9SGqVk68uokxk1JgssYRK4x0uC6p86DUbTbgCkpa4TcrIZhQh9Vcs3
	 OI1OFujt7nesfLOBVaSsR8lbM75+5Nh1w6oBGN2wvAfLuVsIIyrE1jCZVlhm7LLco6H8F
	 FXQyS5Fw1+pLECW6B+MHtOB17idX94jzYMJwFIx4tMoW5AdbqUNkmCeEpLkSmPT7BzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223910;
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
	bh=St+025kRxz1OAhvxl7Ag4oPVLHkBJObLVrEJUPJ7cKY=;
	b=obI1MSbK+Zsj7Mn6oFoG37J9oOQmqcV2tU+Z+HBWeWYp8d92+Czfx98bmi6SSwTnJh+k
	 CsgK1zJpvAyQjVIuSaom5WfEwEIwF4ItUC/OpmSqGqENov+NLmsWbyzEiYiOI671ICItt
	 puyf9QfcHe6i+PjBLOS30CKhCvymM5zbPPD9ZyBSJXHoVVFcKxzo4uPQffN2LsbWQd7av
	 4jD5Yifd4fGXKxvLwdixG0qyvmwvQqO1BDoXeTS9WAaQV1LaIMldXD8crS602cjNGoe+w
	 IqWRKkFSq+fJn69J24Sn3XZvW7c94esclEt/Sra84BNny8yg19Nntn+a6wNRJQHkelg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VfbeN6Fy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012009.outbound.protection.outlook.com [40.93.195.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48213606A33A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48213606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VfbeN6Fy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JIxoD/zZCF9FE70SdP3vIE/EHzCycmY9hR0rCLz8Uw+sSMpB+xpwWo/ISzk99wX3KX+UPWfklQrWGJODi2igyHm0MjjI6pPLBSc1ZnOZplZPEqUZAgamsbPgipstxKDfncwuyflZGxRP/4wVJDV7hq4ND8oP/DjlQiJw8fcHTb8OhXq+uJ7bGWknTx09UTnRBbHv21Wqp6u+L7fPTVzUrozSXFQiVUdTPYZaZQ1ckoZISALNY36knDEvDvMQP8aQn5CgyFiWDc5CDwKo+CY/UNVKVjXPK/I3odykEhP5QT57gLBxOc9NzdEhdDJjNCBW+dhSL4VzxsAKolcksUjKWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=St+025kRxz1OAhvxl7Ag4oPVLHkBJObLVrEJUPJ7cKY=;
 b=iksGpwwIC4Y8reRBTtjEnpYcirWBzuyiahR+AQwZ5sy2LEp6YvOCsQoqG3LseyF/CKH3aUgkGKciKpCjft9WkleSjO7+KAnjBLWuzUabyc1DMtE6Lx1OmJWTZxvLQHiPXtM/m5X+BryXB6eOhMAqqvR3ILK7IciCGwcJgqMmdEu8s6Sr//eiApMZeW3y0vALrMF2r8IGixPGoiqc8iStDk42Ih05CUs8LQOS2x0ZFcd3EcjYVLTxiwqZ4gffBvP0dCFVNKNkanI5sXLNugiAPMDxwsViNYyvRO3ds7c0fB9xn6K3ZkD2s/yQqRq9wybBp2+8Oe19yxj9uSLhxX5ABw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=St+025kRxz1OAhvxl7Ag4oPVLHkBJObLVrEJUPJ7cKY=;
 b=VfbeN6FyINMaA8p99UhnOPyLWu9KUwP4wJ/pS7JQBeSLR2jOUtL9bqDygu8DwVW+zSOfTTFNw/z3BXACqhN4JErnsxCfpbvTmhcfPxs9zRd+NS9qCjOkb2+RZBhqyD3UEY7jBZdlYHs50TPijTMT0OWCD461DG6m3hRa5dHQf4vWdGzSNpWLrCxZqLvgm1oyoW5J/sCrT3D8+5IXx3tQN8s3D1TUlKACrckKLuOIMpoEIiVv6J8CCrhbelnzOLBMVChszC9gBa+ucmwr+lTqyptS/kfXwc4LugF8oCaAn3m5sbPBzr8Du2v0cs6GRyRbSG07SpNAxOo8l+1D47znZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:04 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:03 +0000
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
Subject: [PATCH net-next v24 01/14] virtio_pci: Remove supported_caps cache and build assert
Date: Wed,  2 Dec 2026 17:04:49 +0200
Message-ID: <20261202150502.3350030-2-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: d861dcb2-a870-439f-96af-08df5085a4c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	P4009qq/GzpGVFNINZd5+7nFHzaN7NXjvauw5bDYCD7zQXoneMNMgn0z+OAgataN8016LIfoHXeu6GHdrmFBIcx9sxBCXzTmaSISKT0zszK8Ub+HBC7N+HoXjv11eF/5pMVS+sMLxncgzHY7KvbArvMxfNqKCmXsBXoLbfK2zc4d+GxAr8Au4lfdaca34z8NpJ4qMLtf96SoN36MbYDtRplNtHefMVDFbadZy3hI4eWK5lk+pRSn10WvYtFFwS6/dXrKzLcYdrm84/QyXQfhR41KcZY1hcahOmF4BZMHivpzSXkD52VYncKoXIxVNuplNmaOAEptW+TRMiaaL/fWM+PaVvDkxPu0ygY5QFzTUpaT8NH+I2Z7pAHzdT7y0DkAfzCKPa0NwuiL1FOOeJE1eN/h5E5CjjUTiYwHQIw6RbIBryZwVYa5rRag24S+7FanmUiMvgVzD8h5CAt7iB09kIyh3/DleHdoh1yXvtzl6KtYTQuV62luiCQJyCmySBIBipdrZFMlpA06XIf6NlCKbCSCsHh6MMsmn9LyNkTfo5zxGdRtaIrtwfCx9d+A1YAEdJlnBW7Sttow7fQGU9X9Ng1jL8m1ywDNj1wZAcYv8wCQSvvMRPWoYLR93lMNx7lEgdGN6TcGDbidAWEedQyviQe86yjkyaDsWFiOEArIDBQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1KSAdo4IPL7iu8Ue5GxX4u6mvHN4CO5WNy24B6Kxub6ABu2Fxa3GVDm2ZIWC?=
 =?us-ascii?Q?CUoZdwC6vu75eUEFWcsacN7HtsalgiMLjIN0UncwTToeUz/eOvoPeNOqC1Bc?=
 =?us-ascii?Q?X51FhBizA06in9DbqX4Oo7BOxUAUaASRoyTaHWHXxsItpUYCNWsjJ0yMtDmp?=
 =?us-ascii?Q?EPE06kF3bGP/Y/xD+JUhlbZrL+H1Fe9VUoaoMVvP6bArvgJSz3WcNN65qtuF?=
 =?us-ascii?Q?Zn9dRJvOzjzKuDihWiL+yGA4yill2u98aQOE1weRdVWJIJD29jicaNL9Ee4Q?=
 =?us-ascii?Q?dMAO8vy3+/JjLthbJqKEoXZml1FskhYiHAItIfIVMKJ80wrQ6nQptyw97JS0?=
 =?us-ascii?Q?lpW+LZGM+NZT+COu79ExCvVjmyl6Z/vy+JN+8xHU940PKtJdrF96M6n+0B7o?=
 =?us-ascii?Q?KZUDn+SuhM1P8MDhwBlbrRK2mrPlnNuI4XkgG4fePxGV6mXp4XxeUdF7NK0A?=
 =?us-ascii?Q?ZKuzBEmy1k5PdJkqAcJ9+2xD4i0BPoePHCEMM5ug9V8YOkgHPtWB3lyseYgB?=
 =?us-ascii?Q?7/SymL3/tFGq1dpIy4xh6CkW+X0mNjnyIfJCea3xdv5xUtkGLA2PwbF7RZsb?=
 =?us-ascii?Q?QuU2Gy6GtPp3DIp5zsOKb/KXK1JxC0k5Vq0sXoT5XvOsX0UIIfBogPnOtnZK?=
 =?us-ascii?Q?zYiTjvS3YBE9INFlvR/TmQ+6pV/Y2zJad/rnEHvoVnl2wNiAJ/GmBzr4ZYbn?=
 =?us-ascii?Q?otDEqyv9FWprqYMOONTXNBhSDNL/xgHtoy7gnZ8LOHYqy5PM5Kxq3tvzk3mS?=
 =?us-ascii?Q?KAvvU/fkCdDZQydZ7rT92a86O4+c/WdVpRNaG36f6ZdR4LI3KS+aE/yv4x/O?=
 =?us-ascii?Q?kQYzKIl+bIvZm+AJNcQylxtIif9+gCz4fLOjw9rPwtkrAz7Oc/kAnadNa6d4?=
 =?us-ascii?Q?5UBjMWeciDbZngfy6xCcSjmoxYCOkDcOqEaNLGYPgETjkrp2wNlba/I67bQG?=
 =?us-ascii?Q?Jvpdg12nwTCjI1qO5sV36KuaWW9T6Lr3r8CwCRZVV8k6ngopCNfZ30Ucli2a?=
 =?us-ascii?Q?7qQJNW/B7AvUp29X0kKFbQFW7gGdVH47BwPcDWMtZoZKRfxET1JvxBDoqQhO?=
 =?us-ascii?Q?WDnM6faWgby5nyXoNWAzvWZnT/lRN48K8kAPaD6JqJlLmr03hCAiDPzXBTDS?=
 =?us-ascii?Q?MQjLAUjKzYL1sE+b/swnWpaEb+O/7/cyoI9PIxNUGu1ZhR2UjjZBDEQLd4pL?=
 =?us-ascii?Q?NHCkQ3eY/QhONaq8NK55usAtEOZyOLV/Fu/+daTRxLK2ZIwiKpKgkC2Z4aBq?=
 =?us-ascii?Q?y5WZMOxpXJEk1FCle+hu1tipieKdWhjfAvrgsG0LjE5EMpbD9soTm6mXHEB+?=
 =?us-ascii?Q?RcTMOVjfoOBZilHuaXTFUSOKQmo7FEg57B8fIexPJRU0sFKB4+r7LLwpFbrX?=
 =?us-ascii?Q?K7XyoMP4Zk1jBkteRvbWB6kw+oOzXE1bt+8q5DvDNxsTvtlAarVz8j4BE9xe?=
 =?us-ascii?Q?d+XNyBqvFf4oZbtIx0OfeopwtrfYkduyXHuOUfBXOkkCb/iOge5ax7Swuf6p?=
 =?us-ascii?Q?LbvgXX6ruCwsSyVeJ+iewhSYqcfosqlCsGm976t98cfNP2F5i7d6bi0uOWqT?=
 =?us-ascii?Q?OS0FI1Ngd//IBUp5xmO+04VYC724V5R8ncmijIxKgK4r7OPquCISiAIOC4gq?=
 =?us-ascii?Q?IvuPeaSCqFHLk180muA8/3vomSiEf6nX498ADt6JUa5gU56HpmDS4lltJ/UX?=
 =?us-ascii?Q?PaYEsq3h1G/oQ7F9XTUM3DRbZZ4ZvzvDPZU1fozYiltZfmRQx/CbuEN7hDS9?=
 =?us-ascii?Q?CepKiR6IEw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d861dcb2-a870-439f-96af-08df5085a4c3
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:03.6266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GIiRBN7rjsZ39TAWPt3NGDHsFBvD8Vwxz5YnirtGtU+HljFt8w3Ah/TL9wledfUKObhTm5zR6NEv4EqR+0whbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Following patches introduce capability IDs above 63 (e.g. 0x800),
making the capability ID list larger than a single u64. Remove the
cached supported_caps field so the code uses data->supported_caps
directly, transparently handling a bitmap of any size. Remove the
build assert that enforced the list fit in 64 bits.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/virtio/virtio_pci_common.h |  1 -
 drivers/virtio/virtio_pci_modern.c | 10 +++-------
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.h b/drivers/virtio/virtio_pci_common.h
index 4ce903e7d3a99..b8b8da9d0bab0 100644
--- a/drivers/virtio/virtio_pci_common.h
+++ b/drivers/virtio/virtio_pci_common.h
@@ -51,7 +51,6 @@ struct virtio_pci_admin_vq {
 	/* Protects virtqueue access. */
 	spinlock_t lock;
 	u64 supported_cmds;
-	u64 supported_caps;
 	u8 max_dev_parts_objects;
 	struct ida dev_parts_ida;
 	/* Name of the admin queue: avq.$vq_index. */
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df027de9..3a97d0471dd27 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -304,10 +304,10 @@ virtio_pci_admin_cmd_dev_parts_objects_enable(struct virtio_device *virtio_dev)
 
 static void virtio_pci_admin_cmd_cap_init(struct virtio_device *virtio_dev)
 {
-	struct virtio_pci_device *vp_dev = to_vp_device(virtio_dev);
 	struct virtio_admin_cmd_query_cap_id_result *data;
 	struct virtio_admin_cmd cmd = {};
 	struct scatterlist result_sg;
+	u64 caps;
 	int ret;
 
 	data = kzalloc_obj(*data);
@@ -323,12 +323,8 @@ static void virtio_pci_admin_cmd_cap_init(struct virtio_device *virtio_dev)
 	if (ret)
 		goto end;
 
-	/* Max number of caps fits into a single u64 */
-	BUILD_BUG_ON(sizeof(data->supported_caps) > sizeof(u64));
-
-	vp_dev->admin_vq.supported_caps = le64_to_cpu(data->supported_caps[0]);
-
-	if (!(vp_dev->admin_vq.supported_caps & (1 << VIRTIO_DEV_PARTS_CAP)))
+	caps = le64_to_cpu(data->supported_caps[0]);
+	if (!(caps & BIT_ULL(VIRTIO_DEV_PARTS_CAP)))
 		goto end;
 
 	virtio_pci_admin_cmd_dev_parts_objects_enable(virtio_dev);
-- 
2.49.0

