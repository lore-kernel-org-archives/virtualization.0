Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561116;
	b=UXIAc0JdMZ3+jcsFwdwJT4kjIYOk/hYUdVHpHLDxeidU8BRrLB6TtDI+rhqjW2J8kE/K
	 ypB4VUelM8vQF+tWNDgp2BHd9Oq4skNSAQ2ZS9ZgZor9+fyz12k1UFKiR2NfNjng40hCZ
	 D5hS/hp0JXLVAN/acy9kl16rw4Mj0S1/NcrAqO7sDAlaeccnkQ/OEV7bogPoDfZP8387L
	 /rxR3KFhbyPbHCMkuStfRFVqydXGx4z8II6ZnBgkJtq7G4PWkkKaW+2o7Xh8bSZpo71x2
	 TYgbK2NGIBsTs/YWZnapmFeSh5Y3RtjN333GyGODun3zZYeDpzErrd24GjebQPpftKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561116;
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
	bh=3u4JQVi36wN6EBWXqq2nVxacZMAtuh/BX5ZgoQ2ZAww=;
	b=RkPfp5yXqqhmShAEjIXZMnqRbkymxYYZU7fj+mkAaXo2e7ELALg0Bh7dfqzwAywe+O+Y
	 eaiYC15fotXTFJJRlcakQ7wgudfUNj7ZymboKix+4Z3dlxBIAWnnmeYIpB6vNFsYyZHNk
	 Au0dVKcEAxJypX+vcrF7nEdUHNjL94B4WsFv7DcCVMgCWb/UQMnAgh+jDuTQmhwjHMK4L
	 uQlIGFQdCTvaaEx2HfvkUXOVLlg0Ro2tN50kynrAFjo6RBIpC/N2Dgw2Z/QBdsMuz75kG
	 bSrkm/kdd99YSPQwk4BdpqOADy1TAq+bowaS5zjelKJQBSEnRfENKRS/K5dNGMM/RVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NtqzxRPu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.58
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011058.outbound.protection.outlook.com [40.107.208.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D21606A685
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D21606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NtqzxRPu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B8Qrm/a07+zrLKTPKAzSZI/fVRB008k871hF9BXRqECYfFkOgL0yFWfGMbCdGlG6/vHenMCFj7rH2nuZh9nPK6u832VhKUG9pYUV/+EFRUN97PMn96jGU+aS6qNSJ4Yiw1aSpniPVlqNRvOc9xpUlLl9es7/ylxEVBXkrsR7NOb1ILFAXmbU96yUPuZcjGMxYigIHlhzoBar6jo/pEOTiGltAbxP9cN/nVeSm57n93i6xsNUSsHqh15LDy+A6RAnv6oJyt8WyGLSQjqhLcxpJfoKNn7uVNbY+LXlWIeBxmMmSUYS/i8oLRoxbNjJy8cjxfG6/oiA+JmziSCqO5ZIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3u4JQVi36wN6EBWXqq2nVxacZMAtuh/BX5ZgoQ2ZAww=;
 b=cj2oZF1LSDBUTVsgrbeKVYAjflIfmNZU4d56J+uSbJGvMw8ptbMlZxVLb8pSyaucRlqPWjXkHYHYzLju+3oe+wnj8NYfWyBXqYlMCPYhWxtT24eRHR2WE1ueBAuvGmyzLXQD9PXqqJmwxdvFaMLnk1yeqPEQh0a3Ox7cPWVuIlTzAYQc8z7VZxvSnkuj1E138jqiHROVTyDry9IFG7Is8PrRxPI5rvs3M15+7bAS5E5F/1TIhbAoCBX5/pL7m4DwQDLvMQA5eGf8irZE3m+v9gRvKmz8CnHu74qMxoZNWcQ8rBlKxha+b/3itvY/meC67G+Ww3toYkPIOObciCjP8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3u4JQVi36wN6EBWXqq2nVxacZMAtuh/BX5ZgoQ2ZAww=;
 b=NtqzxRPuGSVEUlqOFjqBJ0QLcU+dybwHWB0kWex1+x/UMO4u+I5DnvK+SZedv4/kS1SB8bloGKbb8tt8g7OYrrCJo0vjUbD+6LjYEbAU/YT/mlcxPdxmHSpFUgz/KPdABgQLLG96nldNQbRNBZb9duwwFFlw7Xlb3uE5qZ6yxcZeSbZrhD3qM88Pq9VFHtLK0GM7YyFBZ1l8UVYdoi14zG9Dtb/NH0LqusjQyCe5yfO1SrVjQXtldyux/p8BzZ7kFmAwvTsQ3/LaTpZf2etUaPiwziBYn5Em8qkYLgdkhGf/XAMEL0OdRKD2BZLz4MqyQBHdLdsMB4fYVa/pSe9WeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by BL1PR12MB5754.namprd12.prod.outlook.com (2603:10b6:208:391::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 16:18:29 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 16:18:29 +0000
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
Subject: [PATCH v2 3/3] virtio_pci: Access the admin virtqueue only under its lock
Date: Tue, 29 Dec 2026 18:19:05 +0200
Message-ID: <20261229161905.37776-4-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2706912b-9f16-45f8-fb27-08df65c75fd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|261223233116899003|1800799024|11063799006|5023799004|56012099006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PuP3P2TCl7uUPCLbkwtWB4HO0naFQTD5trS724LJUkmA/5rcR9zRCIWGjFhoPupYO9bkQU0/kt5+fm75w8nVaMgkdHV+YXvUqUD3TbYv7GZqv+5vQjzaXj7GMkhQ2UrQniSrvkeCK3B4E+FWVszdiug4QKmHCKJuAX9UnJodHprbxqAn/0IRWA3pihFdjzonM/abOdaeOAJJUO5dxgLk3h11b1Oltdxy7v8QKcE1/WCDGtwWy9Q0MTrPflru9dJK79tDzt+QJ60yDCQJc33TkwlAoMGS55wDK0+acs2SIhWidAYlucSnF3Sc8ebLfEdmlsvdy4kMSS0otWF4KLJu37cch1s93cStfYPsaGJr+vueA6Bxr56TJJfrJSheWxA7bUr60HcP9c3KLwLQYL6Bbfyi/2KLflTxxh/5a3Ch8IH10xpJhygf51ZV100rHpjP3tqlyJ35KJyD4OVOz1s/6ijnD9CZuDNPbs1R9tTo4rK7x3jrfKRPGzNPKQflBra+vHC3vuwfY4Vg7ZXgi098jw7N4z6y4p5XTF+REFaE4M9olo4YwCNFLqKk8DzMR9QR1dGeo7mQK7dS098FKA7A+zm/zU4gwZP8pCtEW+o8UJchppXaftSDg05AIuNVqjCYJbhPBEFVFc3FS7rIxuqaEFKbEcUbcQqocvZY7EYCXC8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(261223233116899003)(1800799024)(11063799006)(5023799004)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LNsobGWpBWccZ5VorVf7iG/76o5rgmLtZYtqscBg406mmnI055qALHXEDN1Z?=
 =?us-ascii?Q?fOd9mSBOn46gnJqTNeCCLhgPN+P8uBBdagNj2CxByDUU8OHS9nalwb6OxMJN?=
 =?us-ascii?Q?KNug/jrWCUiPW75wv3diYMR1YukcH5iqrCEJoCql79Lacpg8J/12CRBnboUu?=
 =?us-ascii?Q?oP/6VsOkZPWyePJReawXln0Of6PyeSvnNn+DDiXMMJ6W1VNWwsbY/8y2G4do?=
 =?us-ascii?Q?7zO2OEmKZZXVVJzeljmpKle0QlhmBYMNOvXQq26YNYjP9FYY7m7tCoNz2itp?=
 =?us-ascii?Q?cJhru5yaU69Nq9pl7qLnEqVeK/I/l5WjL7+lSRoY8daNDMzmmR+TYh2VlK33?=
 =?us-ascii?Q?JRmzwlyBP3vLFC5k8LjElalZYo+YcETD7iqq5XQIu16t5KnxpBrJhHUOgzTv?=
 =?us-ascii?Q?rESYLAzmB2l26+iTA8ikpoThyKQ4WTrcqCiN7Zznt4pt2vBs6JKI2NU1TL9S?=
 =?us-ascii?Q?w30U6qf1W5vpP5JT1zzdMe9/2Y3kXqzlY313bf7A0CA6E8/Qp4PM1Yp8vTae?=
 =?us-ascii?Q?Wixhx1+4wNks0Z7MVgK/zsRFhvQ607oqPhcZL3PiDOKEjOksNQVXr3pywfQU?=
 =?us-ascii?Q?q7iiI6Cka7G1PqwANgQsZ7kn3FAnhjMIx2eEVqqINtvrQOTQ57A5v4i7LQQY?=
 =?us-ascii?Q?5HLgONZfq3BmmUVWE9pPD1G1f69DiiWg41lALUq4E1PMg32sJMItpU8sd2p8?=
 =?us-ascii?Q?GOk6AccFkGKu2CaD4gcfUrcB+JMwZLhJzbiSOn4maJ1aYeEg/t9+bLted9HA?=
 =?us-ascii?Q?dnwI53ndrvM7Dn6Xbm2W06LKfkZdpGbCdtQ3eE9UGQFcSE2EfPx0N0DPkLA/?=
 =?us-ascii?Q?ha0aa7q9DRJV1MYS7zpEfX73a+hgQEDtEBiTaH707R9USd0gQz3qpF43gIT9?=
 =?us-ascii?Q?s439biayPZSN74ARtRnXqPcP+j1oQCBkymuMfucFCXoIWb1DjpqDTYDUFAu5?=
 =?us-ascii?Q?r4iJE1dLV6qOms5c5d4tPOqYAo42fygOWkGNTMYAR8sPT4q2wlztg8SkqfnK?=
 =?us-ascii?Q?MfMQELCvsnEdJ43jAxrdl64iFWw4/LM4Hb93j9VGwchrm1qcldu/lp2i20rZ?=
 =?us-ascii?Q?gKs9iVT3fyU1sVY49ZwxXbKzvt9DumlzGXYec1zlaOEhYw7BpzKLRS+MQiq9?=
 =?us-ascii?Q?FZtvcssIi7MmmWETbjrULv9Gp+rdVbN8n0bE1rlnq/srlHgGz0WyHEyNFlI6?=
 =?us-ascii?Q?q9iLP6cUa59QrLxJaO0zSA8UA+navnl/XEtps1n0g3YLgRVeMtG4R9I4EBV7?=
 =?us-ascii?Q?Xu3VGXMjMIv/L2vA4eonp7ZQpnL8aXj/uGCo698D9v6ZKN1RwzX4FhFGP0XW?=
 =?us-ascii?Q?GUThb8fqhNqP9IqqetcPPAYTKcYXFAvLf+GfTFwm1ioSzmWieaxYYNr+blRe?=
 =?us-ascii?Q?zwQ/zEwsJ9r/AiE/YHt8B9y0wyS92CumZbuasitX4laoK5NXlkHg2Bni7EFs?=
 =?us-ascii?Q?lUWkRXk2ZyzYqvdS2ImjcsAQENin8ESllX6Co6liGWbFBHthI9+NVI8JUjod?=
 =?us-ascii?Q?TH9WgCLZ8ocrWi4qwXSBLhRdGy4XoAKH1oqZoXjK7G4CZZVX6/0NB65o4koN?=
 =?us-ascii?Q?nyMihj8SJHPmorRTlPAPiHq3o+0G/dyFntAzSOcoT1kPrUBsJrDkvAUX2MC7?=
 =?us-ascii?Q?JIgozfdsvsB3NgbO1w7l7FiTU6bQi3/zrM9kWCEvOz3fOEBDEXR7E6lED9UW?=
 =?us-ascii?Q?7gyA04d/EgTk2LB9KqgjqpRJF/dlce+YkDuqh6tYUg5XIFCT+5/nJ7tYJEYK?=
 =?us-ascii?Q?Fd6k/rK7yw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2706912b-9f16-45f8-fb27-08df65c75fd7
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 16:18:29.2164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1kfGTcgrFVr/Bi6mYCpXseLlwbXkVtH7li90qgy0Qlj1SEulRReUCdsSAUMTk++ENKB3101DCBmN835jhfcZjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5754

Admin commands and the admin virtqueue deletion access admin_vq.info
under the admin virtqueue lock. However, the setup and the cleanup of
the admin virtqueue still touch it without the lock. Setup runs when
the virtio type specific driver (e.g. virtio_net) binds, cleanup when
it unbinds. The PF stays bound to virtio-pci at that time, so
virtio_vfio_pci can send an admin command for a VF while they run:

- Setup writes admin_vq.info while an admin command may read it. The
  write was done under the admin command lock until the series that
  made admin commands run in parallel dropped the lock, assuming that
  no VF exists before the queue is set up.

- Cleanup fails the commands that are pending on the queue. An admin
  command may add itself to the queue while the cleanup runs or right
  after it. Nothing completes such a command, since the queue is
  deleted next, and its sender waits forever. The cleanup was added by
  the same series and never took a lock.

Take the lock in both flows, and mark the queue broken in the cleanup.
A command is then either on the queue before the cleanup and failed by
it, or comes later and fails with -EIO.

Parallel execution of admin commands still works: the lock is held
only while the queue is accessed, not while a sender waits for the
reply to its command.

Fixes: 4199107e3912 ("virtio_pci_modern: treat vp_dev->admin_vq.info.vq pointer as static")
Fixes: 4c3b54af907e ("virtio_pci_modern: use completion instead of busy loop to wait on admin cmd result")
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Feng Liu <feliu@nvidia.com>
---
 drivers/virtio/virtio_pci_common.c | 9 ++++++++-
 drivers/virtio/virtio_pci_common.h | 2 +-
 drivers/virtio/virtio_pci_modern.c | 8 +++++++-
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 806d26dedc8d..2975463b95c7 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -241,7 +241,14 @@ static struct virtqueue *vp_setup_vq(struct virtio_device *vdev, unsigned int in
 		INIT_LIST_HEAD(&info->node);
 	}
 
-	*p_info = info;
+	if (vp_is_avq(vdev, index)) {
+		/* Admin commands may look for the queue at any time. */
+		spin_lock_irqsave(&vp_dev->admin_vq.lock, flags);
+		*p_info = info;
+		spin_unlock_irqrestore(&vp_dev->admin_vq.lock, flags);
+	} else {
+		*p_info = info;
+	}
 	return vq;
 
 out_info:
diff --git a/drivers/virtio/virtio_pci_common.h b/drivers/virtio/virtio_pci_common.h
index 4ce903e7d3a9..b7b581fcc423 100644
--- a/drivers/virtio/virtio_pci_common.h
+++ b/drivers/virtio/virtio_pci_common.h
@@ -48,7 +48,7 @@ struct virtio_pci_vq_info {
 struct virtio_pci_admin_vq {
 	/* Virtqueue info associated with this admin queue. */
 	struct virtio_pci_vq_info *info;
-	/* Protects virtqueue access. */
+	/* Protects the info pointer and access to its virtqueue. */
 	spinlock_t lock;
 	u64 supported_cmds;
 	u64 supported_caps;
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 698383227112..0ef73a422b30 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -347,18 +347,24 @@ static void vp_modern_avq_cleanup(struct virtio_device *vdev)
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_admin_cmd *cmd;
 	struct virtqueue *vq;
+	unsigned long flags;
 
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
 		return;
 
+	spin_lock_irqsave(&vp_dev->admin_vq.lock, flags);
 	if (!vp_dev->admin_vq.info)
-		return;
+		goto unlock;
 
 	vq = vp_dev->admin_vq.info->vq;
+	/* No command may be queued once the pending ones are failed. */
+	__virtqueue_break(vq);
 	while ((cmd = virtqueue_detach_unused_buf(vq))) {
 		cmd->ret = -EIO;
 		complete(&cmd->completion);
 	}
+unlock:
+	spin_unlock_irqrestore(&vp_dev->admin_vq.lock, flags);
 }
 
 static void vp_modern_del_vqs(struct virtio_device *vdev)
-- 
2.49.0

