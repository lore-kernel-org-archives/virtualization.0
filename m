Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561110;
	b=wImUinpG8/ToXb/eXwNOi8nb+7UeGvN5oskO2Rj2veyL1/qRNnVHOKxJhOMwYJCFhSBM
	 aQH/QgUHk8vHvaynPN8DlrgUJTXK0ff0LNtl55y5YDTTmCg0m4aaRZgttfeJtKPbXr/UG
	 dqxS2wNwPen2v7jrjhwzXcl8vnxR0fHXwHDlYmg8M80RWiEQ6ZUisrOptbXkRPWM5A99L
	 s5y8LOgVB/+XVJXch+3m2Ys0N0s6QMnBGGZQAIj6+fnD5vqIAm2NFuQ+MdBk50Le6Hdf5
	 9VfCuFMDhmtWhD82DSCC+loTti5vJ6f71BRZQu5mV2YkngJSyW1E48r7DoZDeEOHT0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561110;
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
	bh=DRYb6yMxtxbk0HEudx2lGGbKJyD7Ok7qR4jkEnlZ9wg=;
	b=svvr10ItjD/twOH+PWsWYDHr54KDcltDcjUqzw96WYQNplWFt4pIQwfYmdL6wMGrOIs3
	 o8VZv3q8rCOW4O6kNoVTT31GXHNFQk6wpZTz5hsNC40YchYkn4FxYNWz40zZKcT3X0aYB
	 e9SM1cFe1Ao3pN8LiLI9Ngld9gr+KjW+lYJ/nw+owkjs5nmAU2sG4RW4JfXYVn/bM3RWW
	 SFRkiY8eNlQNsTcOmYpoF5SFx+EyyUgnxl4CcEaZcGWCzhFO1NT9B4LiV+7VhjPy0bTKq
	 O67nAQVGU7Ie8aLsSYP9j1PviZXPgFM2arqojrLKRQjxUqIdlXQ4KSspDybJ9iEsJUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=luu+3zsD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.65
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FC4606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=luu+3zsD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KEoYHnsLsZJCQreMkmWq3lGEWp47yz8v6sz4hlYaMqqBIIu2O6EDQfBKagwvRpWQLKXGTcEQfTCwQAw1E6YBZWlzO9TIiaVRU88H8rOYCIq0YXawGez+th5JxKsVTppFJ/so9Uz7lexahiDq2ZSZi08gPkIsnt52tg/yExHOEdl+jvaC5+h/KRA482JiT0rxCpIel6cE6YvzCBOTokL4GBS91feuAZm/NdeAkRMdM6xLxvTLX+KBD3MdYNbEuYi8tVeEkh3d6RTNDN+0Lr2MlrsIwRgcYofODEHE75zZT2ucI83bG5Z4YfIwbxF8bWex2TJMO4YoJX/RoZZE6XDefg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DRYb6yMxtxbk0HEudx2lGGbKJyD7Ok7qR4jkEnlZ9wg=;
 b=aHwuH2M0eJ8/WYwbYYXW49c70I9PkyeWv+SvrKMs9rm80d/UmC88QsbV2uu3UM3Lwd8vA9w43AeKPpiYGWvRRqVwVYCOxJJF8JZublqvGX+qnz1MGOp+XzQSk/rg0iNXKydVDYCfYwiGNrKzfBNt7EIoAVkMC7CsFuBjIxvOC7SwFEBUIDv6DeLPrhMcdNXenu9XHX3nuQVWd8ehhMhVfNJClt4fFO6T3EVxkLunA3YwA04Ckcqw6gRXrTFqw0M3qcxO8JxwjgVR5Oeyq1v6sJUAUQa1331ZI3GCIPVz4otWVjuu4wMlyAqKjD+SINNlysSSZ8HwHtfWgtiENMyh4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DRYb6yMxtxbk0HEudx2lGGbKJyD7Ok7qR4jkEnlZ9wg=;
 b=luu+3zsDxMzU7unQlA56YU41wCC3sZNTXKDv33UKcZi1XK4tMAxvu/sRcg2XFLL3JhHF6W6qvP/3pM+IhpWzGdXfdj3QGQLi14WY1f+AyHKg6Q2CtIcmr+yeJ2siA5UvJlZyS0kMZIjWLPd0xqaZNnNxJYyGIB5wTQgv1iEZBMogQjKTqivGpUddFUDYC2HLhFuHg0WWRT/c6pVgkfVDIIhwHxZP4pR8bd2zzeizm48wVfi6gaHY2YTe5hsQ/cCuCKUQuIn3LvD5wYa2XIgVKsvZZHWayc2+2nhussMLjBl0IvBqUCRR0Bph2Ja/5s3I+as2jYI1T/5FJaaHdLk3gA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by BL1PR12MB5754.namprd12.prod.outlook.com (2603:10b6:208:391::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 16:18:26 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 16:18:26 +0000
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
	danielj@nvidia.com,
	gal@nvidia.com,
	tariqt@nvidia.com
Subject: [PATCH v2 2/3] virtio_pci: Fix admin virtqueue use-after-free after driver unbind
Date: Tue, 29 Dec 2026 18:19:04 +0200
Message-ID: <20261229161905.37776-3-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229161905.37776-1-shshitrit@nvidia.com>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|BL1PR12MB5754:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fabfcf8-0c67-4723-a75c-08df65c75e30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|261223233116899003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mTXs6XQH6iD082AMVxtYKc3fWxS7nLx3RF6THEjWBNFgZIUeavEkocombWOTWXlBwEoMchgL2x02NavweODPXZ51SzcEc/jxHLaAV6zugcdT4s2G/BePM/N4s45HlZGvPKIzUE650K+FCJ/tBdJ3qdrnQqAvriv8GuM9jXfJCw6rpAacXythziBw/4mJx+6vzXHTnpZUlc1lBvCkS+4aaTFsjMC6UIt+11s2NU8148s1TY5jT6zLweLqr7e6wg0sao9SH2qq2DM0n4OByCmnyvuviHxEP8ghC4mBkNXe19avdGXYws02/ONuGFzVmcD9/AHKUc8O0R8BRuWdBnedgWzHr7MYLliR3cnZKLjkiB7QbWK6j58s2dniqRbjaXaIL8UuXja48rs5dmr1GB83Dw2HloQ5my9+y33CNHI7LytpzIhJTr3mEJ/fvZGO1mldS/k5WEbg8TuFUKAUDaeR+C0vkvo227gI0PReEHojqBIW9ekKpuO/OMDKi+3P+mUK1AyRLEw9/vfchECdRDTI1JKpuE8PfDgdlZYBqkTy0otAAehMHg7S88Kx5pwKnuUY7om+4uEFIEEgsaoDavxy57mK6Lj3eJHWQkxUahd/cKwk/x9AAKv17sLpJC3Sm8/1dG81hxLqL4GXnHK7zqJy4j4fXCONoG95Xn9Rogl5OVY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A3ABK5s3TJsRsr5DBYwfmmZUpuB5cDgrbji4eEMx23tJ7rBs4+T3xDmGLhdx?=
 =?us-ascii?Q?Vdhe0KA5ML1a6Cu9CYozzEsOjGM32kIx03Jy5ocHw2bJmH9TxPN7B6EiclGc?=
 =?us-ascii?Q?6fQs01H6yWUMrQ/zFtQA6zRK7M1xFOcfoWP4Zewl8VxtmDJ+WOSQ/DnFxq4B?=
 =?us-ascii?Q?ug79zblX3sIIF4DnSGL3hr3hNmAvc04dQbPb/gi+sSYjDgIgqiYQhvXeZdEl?=
 =?us-ascii?Q?twpsFPliVKqB0qVpSB4wNWOBXhYWaWlnnxaWIxA63BO0KuukAE1bFhhdJsY0?=
 =?us-ascii?Q?5Y2UuXpDgu5Wv2rma7wn6DWterDChO/sBCHcM38xIqPaZzOVa5C71MITHyK1?=
 =?us-ascii?Q?a3Yw0/gfQrcz2LtTYB6wLUID+ZfudXX76B2hphV/2Q3LPkarRcS88wu7xfdO?=
 =?us-ascii?Q?+Qj0v87Zq5GfeXWBRK4VYoMQDd8T+DUPinl8Vl+x/dbpMj/Fl/MSVhstd6Gr?=
 =?us-ascii?Q?Uy9+WKjUpkJrawXVwXIuc69ijgX8YLtSm7tw6hd0gdZ9E14vDZ1VvClQ5GNc?=
 =?us-ascii?Q?787UUXGe5D2Qf5HB+hcDMxOJpwz9CAInk5Tfcpz53Dnji9JEkMOrkjMXbPTU?=
 =?us-ascii?Q?I9DKB0JG0BavYvR8LSDfPvV4scORQF3MqIqBjabIGHnrUQkPf+FkuhKP8i1b?=
 =?us-ascii?Q?kmhwGHEgys2qeVQHJIbURplj54GDB17PwZv+E9GaR+YzuriaZkuzmNZVv6fO?=
 =?us-ascii?Q?JxU4oFfYRIQCKVYr2aHebaAcSaGEoiTE46ul7yv+/JX1wTMlLVjwkuYQcQHZ?=
 =?us-ascii?Q?Oy5AwUeHmzwT+URo9XUZ04VqDvpBg/eQF7u5f906CCo7ADBPyAF96Q44KWFB?=
 =?us-ascii?Q?X73Wx4FVf5OxxObNOSFopGGCP8/0pJezzk4bT9KQulT6rToU78kD4eorgVJi?=
 =?us-ascii?Q?zaVifnc7RrqgR4FWj6/KjR5hZG6vMoVCNhrRpAA+C40sE/IeV9fheofs4pSN?=
 =?us-ascii?Q?oDjx0p+TyY/gf7ZJGQr536O2yb+bIwTwKhFXjyrKHdVpKeoYUBTaA4ws6rb2?=
 =?us-ascii?Q?IJp3qOAI3z3REsrBZNlSvIFoJYQu9T4fjX/rEJ1fens7vZTL0h8x7fHmtLEA?=
 =?us-ascii?Q?q/rcthRtFdmxNOhfUmU/xnHA9xYceDX/5e8hNMY/TrIDdEolSbqhTdfuc3qO?=
 =?us-ascii?Q?tfFGUlWT3rXUxdYelth+L7ObPkEh54NrcggduXKTl64bjYbioplMuIO/WRn6?=
 =?us-ascii?Q?DqhrLgTGwcuFWZwIfO05QFeiOzx1+uxmqmfJfOfS7H3JJ6EolanWeOuV2oDl?=
 =?us-ascii?Q?uqNcR73KtGcrPdAYgfvpFk5WUgDtU5kJH5jo/wbV7aD45vJ6txve1XUJWV3K?=
 =?us-ascii?Q?+rsZVjbQ9Ubas0miSVdbBfZFOQHkm+gzc9o6KwKwfn+MigMW23OYg3yrM+wf?=
 =?us-ascii?Q?+NOKNxU0j8OSg1oiCLpNCfbwyZwKOC6vSGqdwzvCeTzRzKCHE41Dv1UJ4pEI?=
 =?us-ascii?Q?eedYsQ8E/Lk157qG4epaTClQG4ISX7fmHpPHmlmAWPNfXkuHi0eqqFYgsEIn?=
 =?us-ascii?Q?cWAG6mV+A5iRooRYAmXcmOo2rSqk0JHF0Q5jScUu9fsUqZQ2XcLBdFwFoIP4?=
 =?us-ascii?Q?ooYT1Tl8jtMzvXueIEn8HiSS4mYZH+kmH2ZeEgZ1S3xT1K3oIBO017qqFxlo?=
 =?us-ascii?Q?cPX0bvggzmT1orAx66Se0rtBT3yh50i4h0UmN7Q3koXFIZ+nONpGEEzIxWDB?=
 =?us-ascii?Q?9PmM3Kp0OqEoLE83Z2EyjMKy+EYIZ8o6cp4r/u+ZnQlQMfmr7lkVuTeqMQIr?=
 =?us-ascii?Q?Wbnttn8pZg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fabfcf8-0c67-4723-a75c-08df65c75e30
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 16:18:26.4088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LQfvl93yQENeubq2G6yImodUkXktHs3kBQf8KttqeTgr50+6kq+QSoM8BHyG46BCTVt3AUgcXpAq04OdmIW4mA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5754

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
index 79d3395f3705..806d26dedc8d 100644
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
index 78b9972fbb16..698383227112 100644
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
 	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_ATOMIC);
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

