Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953920;
	b=JStqC3rWBRa6NhUa+e+rzyygJ5GgWjahl/qgzIXCER83HWMC74Nz2CXsl52clQ3/VZeP
	 ga2ar1qZrv+dlRGG/i/5mt2JitDVJzxndeDhry53lr2DTg57cgQo7vuBsYDAyKj43F8cQ
	 sXhROGivv6z/1RS8fqvLrJaxFp6D5mWc3Qi9pdUnovs3mhL0L4Eh/omGGNJ5G9EGMrUJp
	 nOuVUCvdzuq5bNqwA4J4K0F8C0VjTgcGlcbrmyFIKZt4SO7rduPvZiESGg2cSUVoSbwdH
	 czidOny2A4EX1pTcfVzBp0HzBIP3VGeuVW0g5PBBS0HApyOzEYGNpkAO7MHcUfTRk0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953920;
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
	bh=ruR+dNyfbrD15RXgLW3RsrOfg1yZZ68l7Pa2ffAgFCQ=;
	b=qAaCdDE3fMmKx4A1NhCgOSB5Y3xG3e61Pa487hUjiHRRNf9XnEh8+apjIAJwv5ndJuP/
	 GmpSfjyHJFag1YuE0t+qfBq7szpJ/5eDV/fIwV/rP9tKpeB9FqjJpDjkqg1TJWP4hbDvg
	 pSyNBuOlTixVTs+hiVXpKY9jwRskOiThDZL1PPY0c0E+gk21cVpQ4T6B5oUE12NWYlzMr
	 5NYPRB09JHudIIQpdUymYiOm4y51v6Vww7W5t8AWMu9k85sM+gc8mJ0Jh7E9E9tsKW/75
	 DPlB2fSqdvevvEdkLVE3WhXSA01q7a6MnO2HbW11AOvnhRRASF1zFJdesWNkwym4f5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JlQsMmho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.50
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010050.outbound.protection.outlook.com [52.101.46.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691D4606A6AA
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 15:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691D4606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JlQsMmho
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ue7qc7lKpHwKHVb8tSfSe/gryWsg4BX/8IzfjOgWKfJhcMng4ZVitsaa57e9uyeCZHYiRWeh/M0xACPy0EqZB9DZ9GaD0tZZGe9Jx7YPhUcg5IOx5TNBZbGE9RT7kmwi2luuGcjY7RcmjcbmfP9Ttk2T6u9IRIgmzb89zv7y+nJ/uycx4lBZFuYoLvJxLxlh1KzJcEi4Mt9hOhCg4NIdQHAYZJfC0N5+xWfooKNf4igMBqCKCVyNMe6TOyb6/OKsdKJbNi7su+ogJzCf0akRSm3PO/kEYiP5oCaRLISUp7KJPaDlTM2GaSnbt+sGTBZ3OswjntR02ydGvdURgyEeTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ruR+dNyfbrD15RXgLW3RsrOfg1yZZ68l7Pa2ffAgFCQ=;
 b=g3ZLX+heebil+WozWQY3vENMnrxeX6q5Jvszqw8o8jbuqDutEy2BR2G6+5Iq8hhRuCfRbQcrFrX+JkKVPh91YE4zGBxXedLjQWWAXbMwFlI7E9lPQvQLOfEHX6g9cTzHIjL0vwAd+yxJo/yaBK3tg8lTQT+WEr8u9W41CrBSrjJLyEvIIPNje1IKyIbejVbfnp/3PXkc10Ncf52f2+udbdshXUBK1NRddn9F1ZLEjT8j87ZSodm/SzbJ2idKs57qLkcXTtta/ZR+ipMZSdCyjT8bTAfKKCMN5ijUSVxoP35T+WUGDwVnIgHajv0v9KOsY419zuNeiuPbLSKg+D6EHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ruR+dNyfbrD15RXgLW3RsrOfg1yZZ68l7Pa2ffAgFCQ=;
 b=JlQsMmhojH17ManqCJqq/n26DKiKqpdiub08jprCl4X4g8CnuEgsL2GPvHtqrCfgiZ5z53LW6D0BgfxGJDV9EIQpbzb86VOkz1ZhI6oCcUqtPSp5DufE3N0SF+Rf3ejR7XNymxygeq2SmWdl2yEqymK0bnCe2L85e8zu6Wc0+DfVcBZvaPtpDa0/aRNalF4Dr7dvjwitW7GZLpNvy1GvM2KBd5xkv7lb3Q/aBuZEZQvicZpUN5FoufAyYQrrfNERXm9xL3kzk1qFdNJe9zaV8atFChoin/8luVGcKTnc2jZmVDPC1Dg1dBsmH80CgxEkn1L+AqHyt0On7uoTOjiX1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:38:36 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:38:36 +0000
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
	gal@nvidia.com,
	tariqt@nvidia.com,
	jiri@nvidia.com,
	feliu@nvidia.com
Subject: [PATCH net 1/2] virtio_pci: Fix admin virtqueue use-after-free after driver unbind
Date: Tue, 22 Dec 2026 17:39:06 +0200
Message-ID: <20261222153907.3967572-2-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261222153907.3967572-1-shshitrit@nvidia.com>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::10) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|SA1PR12MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: e0cd09d4-6321-4b94-258b-08df6041a4fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XgfLw3t+Ju4RkMlBq/cfXUY6y2o6JPQAuV+lSTHorl0wrDcDaOBOeeJtyxAaWXBdO8ozqvauyTgfIf8wa8FbQiqClG39DMC3wMD+1R9ESxeeqly6XVZActCFGNwg6Ia3n2nfSHbjO2ad0Im5pL5DekVPQwP0M3wT2UiWHrLkeX+hBJAdZocoHako2Yw3oem7fYxq+EZiUELIYDkHMkDqyd3ygc29McO8NkZw0s205IMUAGCoLb4az7SEwH4ipNUyYZTK+vxQXsBesiRHyeTclfOGcAXKS+IDyuUsWATGPCKwxTu0M0P8OppV0QF4JQRSyYzUK687i6XaBVITTOAe6dezmuwFMRa9rNEe3UQ11kaqRRJUNvBeHPIDklU32usUglET4Fbc3k1lBdt1JGw9JlqZOf+xVXP9x/qVLe8CFZejj5Ur0H1aVsvGsnzAV+FTd4OS3m0DaS/QQ0D3jr3TyMMRGcg7TXp3c3HASPK225eeCwZcveJ6pJx4Ddp0tvusm7aSiVZStO0Uk51xoHVIWNLOwrqTIQ9WS5GfzvZt22f2Nfzxq1ouz5c5JPxyRNGdQJUiUHK6it5Xd+7WvA+fdVHtmaYyd3JEVSHVhc8qNBR3XpVu69azzPiNY5kF3YkediSNKyMXYLUYeQHfG+s3flX8t+5Hi8GXP1HIvuS4wlg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DbN7WEbYU3+ULkrLwVLWHyQ97+U5Zyemyk/be/buzESzB/VKt7GjKcIMKPQv?=
 =?us-ascii?Q?zEeclDfl4whNjTZr89ZRhiZr54cdER2qACEtbdPddbUt6cYTqenqiFlkaMjV?=
 =?us-ascii?Q?qn8kr7r80AjBwFzrXUamtjALuQPn+0IS/wfCqDTiLMzNRJ1iDw1KOnUz8s/f?=
 =?us-ascii?Q?NO7jP01ZEi6VEuTtTC+yKC7b/RNZRZ/2mQWOLwP77zOKyk25p07xz95Gs5a+?=
 =?us-ascii?Q?C5vI/zIi28cdCHR0zrqCEIaB1LAdKXHq1/mUVMeP3BtJzAtKqPaf0cpihNce?=
 =?us-ascii?Q?99WjsB/zHV5JO3OvT8S+IdssoPM0s/3WSyeVxnAPx+yF4ldGFhXl/UvEzKkT?=
 =?us-ascii?Q?Bc/DwDYRaA6ZpThF3ciE+BdaFg/9lHrmTsa8wW8+7jvJISFk+2LBmlS67cgT?=
 =?us-ascii?Q?qSmFcoS+GaqlUYjoGKCW9aGpPkoYJwj4xYu7Fv4wpefdqbfv4O0SuFzWQ2c2?=
 =?us-ascii?Q?WDoEppsa7KVwd8VV+KzqIT7SyT2MsApjZOQWCjQK2MWjtAfaYDrkKWzAfqlJ?=
 =?us-ascii?Q?3j6YRFxz6XLRdht52hMMwyJfv8CofcKJN1y3NIEsh34sLdnwRgqDixnvhUwb?=
 =?us-ascii?Q?kLK1t7glkAaY8CSusRoLYjE+kBNP1yubwIPIGEjmkTVNLvTfIAfHo4d4f7Mz?=
 =?us-ascii?Q?+bk04l8uoZA9EcjmSRbwpEovVTlE9VFFerMoC3MWL+I+//zPHswmzVAAWIum?=
 =?us-ascii?Q?uPNxeA+qXeSlgqAu2f+AmGhrhu7BerUZgGOL9m+0hpxKgMee6NsfIyYvbTae?=
 =?us-ascii?Q?9b8dENPWVEf4J7j8e+gFAqUyIAO40V2fxQHPLdu4T2oZAMY3h83yANToqLst?=
 =?us-ascii?Q?CiPH5ltL16p2r5amFqrQteDsrcDLg3QJh59PCSeujwyetgqsZaZrAuEx2RNE?=
 =?us-ascii?Q?yQ5kn3eNXoZkN/mt6DKR1XKgR4yTjxGttydMsM0yaJhQCA+82uSYICS7LNkh?=
 =?us-ascii?Q?7TUrQGCwNmNa8GixDegBy3SIt5xxrGxxFw3pvkk7exVh4RTbyu0uReNPamWX?=
 =?us-ascii?Q?L9FTdMJAEGZtQvjzWeFwxW/tFe84IzGvASq8FLuE9HBigCH1jaquAC+UfDP+?=
 =?us-ascii?Q?OBiW23wqVA16crOyX6vof7+xvRHXN/cytVDvNL0H1l+ys5DrH+gnVWi2JIts?=
 =?us-ascii?Q?AqTJGHKhEAnT/3uTsilzkl0eXtSCHNzkpn76q1v1TMCRUYfHx86PSoH47Sn4?=
 =?us-ascii?Q?TFuSXfgAk+b9zTe0ev5BIxbY6bID4iN1gN56E9KAI45oiG7XW2xxUqbDqy6T?=
 =?us-ascii?Q?8FsmdfE5WjDGXWb/H2CdYY3jcGW0HV9jkp4EBkZ+x1ZujGyiPizPdLrT3HJW?=
 =?us-ascii?Q?9ZRTbzpcvHclY1VzpD0dBrTreS0vNicUskpLiW1c/SFzYe7aiD4G+oJeKIol?=
 =?us-ascii?Q?of0ta7PZEf3C5Uv7hJxVGujdVrZ3s2Ph3W6H9Dl7hmHI01ofgZIGK461mK1I?=
 =?us-ascii?Q?5A5qSPRle8cLJQJfAyIEVI5w+W2MDeNuYWD2vZGn2CCjsmgBkq1ywyVbb5Bo?=
 =?us-ascii?Q?mGTU9ICzPB9ixSwRIlUpR7SuNK/Qf0IJkXxHDvdhYrOjp9FD4Av3ZHjGXynj?=
 =?us-ascii?Q?q4UeYOp7vErhajNlyFW7CLmIw4J0vdHmWFgxWr7Wnvhpycsz5U0f7sfzCccS?=
 =?us-ascii?Q?jsKzcWvyBvKy/V6Du5ySs64AOcncfNy4cu03XA814SEN0H/7Yokj1/fnhkrJ?=
 =?us-ascii?Q?FPI/GUDgE/M5q/uDTMne5fa+hpFqN6bq5eZzs4/um+sWdF7VxPSs3IQYpNay?=
 =?us-ascii?Q?sdvhPtSZhg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0cd09d4-6321-4b94-258b-08df6041a4fa
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:38:36.7918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: icM9t6w3yLZS8NdokPGEGrtEPqnaMovmhctA3DFEfKJjVA7aahPKeqT4Ren+yV/fJ40cH0V/Y5yKfrKALHZokA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143

vp_del_vqs() frees the admin virtqueue but leaves vp_dev->admin_vq.info
pointing to the freed memory. When the virtio type specific driver
unbinds from the virtio device, the PF remains bound to virtio-pci,
so virtio_vfio_pci can still send admin commands through it for its VFs.

For example, unloading virtio_net from the PF and then stopping a VM
with a VF bound to virtio_vfio_pci triggers an admin command to stop
the VF. This command accesses the freed admin virtqueue and crashes
the host.

The pointer used to be cleared on deletion, under the same lock that
admin commands ran under, so such a command failed with -EIO. The
cited commit removed both, assuming that no VF exists once the admin
virtqueue is deleted. That is not the case. The admin virtqueue
belongs to virtio-pci, but it is deleted with the other virtqueues
when the type specific driver unbinds. The VFs are removed only when
virtio-pci itself unbinds from the PF.

Clear admin_vq.info under the admin virtqueue lock when deleting the
queue, and check it under the same lock before sending a command.
Return -EIO if the queue is gone, and skip admin virtqueue cleanup
if it has already been deleted.

Fixes: 4199107e3912 ("virtio_pci_modern: treat vp_dev->admin_vq.info.vq pointer as static")
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Feng Liu <feliu@nvidia.com>
---
 drivers/virtio/virtio_pci_common.c | 11 +++++++++--
 drivers/virtio/virtio_pci_modern.c | 15 ++++++---------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f37050..806d26dedc8d9 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -274,11 +274,18 @@ void vp_del_vqs(struct virtio_device *vdev)
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_pci_vq_info *info;
 	struct virtqueue *vq, *n;
+	unsigned long flags;
 	int i;
 
 	list_for_each_entry_safe(vq, n, &vdev->vqs, list) {
-		info = vp_is_avq(vdev, vq->index) ? vp_dev->admin_vq.info :
-						    vp_dev->vqs[vq->index];
+		if (vp_is_avq(vdev, vq->index)) {
+			spin_lock_irqsave(&vp_dev->admin_vq.lock, flags);
+			info = vp_dev->admin_vq.info;
+			vp_dev->admin_vq.info = NULL;
+			spin_unlock_irqrestore(&vp_dev->admin_vq.lock, flags);
+		} else {
+			info = vp_dev->vqs[vq->index];
+		}
 
 		if (vp_dev->per_vq_vectors) {
 			int v = info->msix_vector;
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130e277..107f3d868aa79 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -85,10 +85,6 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	unsigned long flags;
 	int ret;
 
-	vq = admin_vq->info->vq;
-	if (!vq)
-		return -EIO;
-
 	if (opcode != VIRTIO_ADMIN_CMD_LIST_QUERY &&
 	    opcode != VIRTIO_ADMIN_CMD_LIST_USE &&
 	    !((1ULL << opcode) & admin_vq->supported_cmds))
@@ -97,10 +93,11 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	init_completion(&cmd->completion);
 
 again:
-	if (virtqueue_is_broken(vq))
-		return -EIO;
-
 	spin_lock_irqsave(&admin_vq->lock, flags);
+	vq = admin_vq->info ? admin_vq->info->vq : NULL;
+	if (!vq || virtqueue_is_broken(vq))
+		goto unlock_err;
+
 	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
 	if (ret < 0) {
 		if (ret == -ENOSPC) {
@@ -354,10 +351,10 @@ static void vp_modern_avq_cleanup(struct virtio_device *vdev)
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
 		return;
 
-	vq = vp_dev->admin_vq.info->vq;
-	if (!vq)
+	if (!vp_dev->admin_vq.info)
 		return;
 
+	vq = vp_dev->admin_vq.info->vq;
 	while ((cmd = virtqueue_detach_unused_buf(vq))) {
 		cmd->ret = -EIO;
 		complete(&cmd->completion);
-- 
2.49.0

