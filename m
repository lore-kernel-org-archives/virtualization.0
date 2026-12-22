Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953918;
	b=SWTpuOLb3HY8W11pNLjZWoqugYJi0O4gIciWsQSml8Wv1V4hh8uQQ9lnwM/70y0GqqSN
	 Se4rM9UlWKOdLkAH80x43zW71SRsbe38CEmHXgL0Yf6lIuh1tMDQxzWO4VSX6CEDBtRTv
	 ubDAlg9NUF0wLFClomHHFt5JMgTBAqPgCsS5PTS8+qQFiETZNvru8lLUz/fFbjOLK5e/v
	 4Jf9uOGCBfUU0MJmwvyFURFrk3kBzXrHEny67Hc9RXAT6FoAg5lgq4Hc8PXcHimrRWyeq
	 CaIulrHctSDrDxXGtOC644XkC9ZTpngp8X4Bz2qXWqgXhZF4kd2PqxPQl4OXMLDzd0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953918;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vcNNCnGEacu6ZUF80uOCOb/cXPcZGzbTX540Tx5SFR4=;
	b=R8BKg7Gk7yrrTICU1+IJD9BFtGCL5fC5Fzbjz/ZYzUwsX28XT4sI7ExShfuoA+f+INDc
	 qKdSsi9Hb0HQNoKnmFAQ7f2DZFG7GglePjkI30hOK2X2+TpXhSnJ/wn7/f9avP7lJoVD+
	 Ib7HpVPGfEHYOx8Ce6zZ9EdvTZOp1U6W10mgW+NinYlva+x2JEu1uL2vDcT05kAet607h
	 6Wg8q89RdHnJGZeuRQTy4ZgbEwZRCAlx15jm8ZU1zSFnRLFusetuN/K8J+OCnWazxEYGp
	 NO//PP+Uhq/A4lxONdTk/qW3VBjQQcgenajzElKYnYpPZBnxbvXGHVazJSL3y1g33GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oqvA3STY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013003.outbound.protection.outlook.com [40.107.201.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EF160A260E
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 15:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EF160A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oqvA3STY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkSVmOe9aUyJz2d3bHh30+UL1JY7Omi6kyhpLm+HKXlzxo36AehpWSIvLelMteUV91uSzmA6jYAE/WKPZeEvuffvzwZdvyw34K8NPw5ilO8O5YwUlXErvgyDwCxa7NofeYBnO6LwKhgqjTUrprHjOdNAW+D+xHk8fKXiuLMVbzcWlUMDuq4tjp1QEcQlf8i//qXNEfqcZ5ixZa2J2vkunU1CPY5fMY8ZBcH7s+iV5bBLmUOeNJwG7pG0BrX3Fd0iAPdWryL0+POZ0Xj75CLd9tG7GU/ggRMKDqP17PPpYjamDR70aPva5UGrahSWld+s1A+/ywxldWaDX1L2vWcZQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcNNCnGEacu6ZUF80uOCOb/cXPcZGzbTX540Tx5SFR4=;
 b=U2Ozt/ILuj4SDJHTUbW+why66b2s1w2PL1FIlZT4lBv39ENjIW7lhPgofwkuCvTsh4qFqS7dBfe9nDRNL3ewzAqmGMqaH8S70Biil0n77xxTwHg22xvVyoiFkeruTGQM1wCsDJ+n08Ann98kZEeR2OZo+M7J4Yn3TqmgsfLXu4CPcSGog/8TtXSnXy9HMlzKpG41hdtO0DiRxtM8d/7x3cY7bFQkR7inO8AaCCUyhu2ncFwW8N2ygyiHlCmumEwccvQj7LKL8ZqtDLLLnAY7LFHze/SAxl0lcHDhueOLePF/unTAUPVklQgnHU2qMjJ2DAyutuZnKGTgTBOvrQUGaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcNNCnGEacu6ZUF80uOCOb/cXPcZGzbTX540Tx5SFR4=;
 b=oqvA3STYESsS3BwlrWN18PQilWcEGQsJbJNfxFjOJHC/Xp2kQp8GYpz5pLc3zJ8oWz4CKAXPb7hQvPaDs+cOBKcMqCsU4CayUNItAeFVA1wKnk+1jLpVOhRo8oBAP2gF9aea8sLKy9ZSB5+beO6vLvOT0N8zl6MFyQKLwUZH4sPD7iCd8nS1aAataVY+5ZW7AM5rAeHMhHyrnhIUrQ7AfaVLZjBtC/1uInGCO/MgErsHqREP0K+JLUU+cAfOVXgqcJMBBop7NotP+VUUsE76HugUF98oh8Ag4ovfIGsjerLDHenE7Y4tPk2JSq5LmZORkQOxXjl3S8fgMg7r4RWoIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:38:34 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:38:34 +0000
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
Subject: [PATCH net 0/2] virtio_pci: Lock admin virtqueue info across driver bind and unbind
Date: Tue, 22 Dec 2026 17:39:05 +0200
Message-ID: <20261222153907.3967572-1-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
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
X-MS-Office365-Filtering-Correlation-Id: 7fe9379c-d956-4823-2ed7-08df6041a332
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|11063799006|3023799007|18002099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	j045B4NU+uyKPwcwbkJ3akaN3UXj2KFKjEoRIeBx9e3LSGqfgCEDOO963U+6VPgmkVOiiq3L6DCicre+g5YmardVMTlKQOXp+tmjWx9UklFSx95ElMz7T5lKtzBWu6ZLTkR/D9sNLCCprIteBsN+jEnPuS482RvrcGW+rYhBcYIof3lC7Zb0RapGj2HWZ1FAF8OoTvfyQWtRUfY3ptUro6aROUXCuVKnUhLDoHN41BwIa4UZR1NYcfL3/S9sNJz3NbbSw6ZibaZ2YwdCxabPDnQR1gjVsA5pKO6D2XxY5UOur12nnfwSJYaFql4KJR5/KEQFmSzTF4sFK5qOMeFqudUTQm8DAusuuoXIZecI63eZZ03+90ZDFoNDt3Cv3f3v1irBy4PdCf+2eDo0EA2eb5+q88urFV8gYVrOYRw2ImzC/Zka9ySNwO3TGZaw43o1ll1UIqeYZ8c/hTbwG1bjhhMLs+IALDep8Ye/gv+bPfrF9M2BLUBF6gFpGAS4n5DAa3075j7oqhCTGfSKmv6tZwcoW3FOAl+nkZD04xKHDj7PA7tUgY3AjS4lZK6yoIgbRLjZTH1cFOt3tiQbifJMjBMS2Xha8U2NNfpISFU3We/8OA6KWYiNQSpbwdZ69K5Wzswv45FBTYr46nBmRmLi3HTAo5o3Wx7LTuwYAAslibM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?djU6cH/dN4K28dOnnSFUcga3CMWRRf2C4+lPUjyY7oT2t3UTL59S135SRTiw?=
 =?us-ascii?Q?H1WJwBds1eVegnNpAqx8TuwhHcAQAKN6ujIBpWcdup9nbf+zVEbXlkAGIJXh?=
 =?us-ascii?Q?fkj6ygO3j29ogDJMszIXaIckYLLBnRK90ErwrJPLqZdsAb4V1ibB0XX1GROZ?=
 =?us-ascii?Q?tYGW9lcqYm3uMeSBtEb/WbjQcIozbOmDs6WHquCl+HMweAeaWs1ybrIPkBW9?=
 =?us-ascii?Q?tp8RNNLVKlPckWJ5+W2F/SeKcFRw4A9xy23A9k8Li6EXa9BWUQPHUDOp3fY9?=
 =?us-ascii?Q?qFV7OSF3ZnnfI69tRilMj0/gYxzhLS/lUBcaZC88CPS91RrMqnZUqisBeesS?=
 =?us-ascii?Q?9Cxu1QO1lnZyiQZdc0TZdauKniGcDL1KTPtSH4Jb8pqsPWqWz+MqJ0VcSSPs?=
 =?us-ascii?Q?ocbotWodahB+uyzOO7kQfBv4r2kU1dydF0i4sQhOcPX/9Uh9jUr5NjzS0SER?=
 =?us-ascii?Q?pAFHrt+9f5W38maZ/lqxyrRQvpD6Kr2L1jmmn0pYOn7r5gBr2JPxwFe5Ab1D?=
 =?us-ascii?Q?Cx4yl0zz8MjzdLssvo2dLBng3EAP7GPC/GANq9KiugcG/4iWVLUBUQWbvkGB?=
 =?us-ascii?Q?7Fuf92c8bLAR+XHTdo6INHOK54LAOao65I4dwEhm4AJNb/aUkdMuYDMl0in/?=
 =?us-ascii?Q?owZZzRj1EwYzRDTzPHxyCGIjOazQsDV1r+JbIx4TjtfGX+sr02f1siEnkYd1?=
 =?us-ascii?Q?e//tw1QI7F3ahvpLTvuPMCNuOaoHzV0nWoaDlXMoXhK2KIhlsz5F4D+aGZOa?=
 =?us-ascii?Q?bE1IzvY4hnnwZXOiTAXpkTX/F1yIEfqaKjx4nkDMocFrZgu9K9ZQH9TO1NZU?=
 =?us-ascii?Q?XgKJL9YJnoIKB3ULJ+T1/IARjOTFwnAWDSuH9z2pprhYnEniL6Lgci52LDyk?=
 =?us-ascii?Q?s5wyEUztONgHWPFiVVb3pFdvXC+F87WdzuZ+7HJvSaMqbjSNOfiOYEgl17qF?=
 =?us-ascii?Q?6BYT388y2w9IPpUL2HLRbo2/qm8Lwb4ZS4AZF4VD22wE1OxmqFK+ezEmGvYl?=
 =?us-ascii?Q?9b/iS3W0XpAI3dwyMH6YbKm1QKQeo+5so+HEgN+vRXCMT95MRS3Dkrv/osX+?=
 =?us-ascii?Q?RVtZ7Y6p1gwt7WWUlZbtsHy1hSYMOvaSI84m4RcD+UY1cSkZ8uVJmChIMvos?=
 =?us-ascii?Q?UK2tUz2CNFJovA27BOK4WyyW5Ek/vqIeiVM5yMvpncHqe5Dwb9zakB4YRWm1?=
 =?us-ascii?Q?88ucXvrzWnD+dYj92A8a004dBCVgD0wwi1hsk2sFuktAd8SVtt3fBUxJpV/w?=
 =?us-ascii?Q?RyoWpg5t9WD9TnRYgqs0Jb6S+hgPjjH6Xz0YZXDZF8DYtgL56E9H8l5g1ouj?=
 =?us-ascii?Q?R/MVW+XI8BnJRHQSRfQ6ceABUbXhl9xaX8DgujJLP74HadiAwddYVmQCc3p3?=
 =?us-ascii?Q?+gGS7a/U2Yr3BdTYw3jM0Uv3V5ThsD35lyN3CQB0j4PXWJXI9U5BseZNoBSb?=
 =?us-ascii?Q?JmXRwHaQF1oUK44kM6TqTj6uAw6uv94seCYZ7WHb3HmiEYI+eQd/j0abdpdp?=
 =?us-ascii?Q?2HLHQd+MYN1wM46+tqdhMvzNDhUMmunSdHIw5+xg0EeEpogNUrTQF2rkOymn?=
 =?us-ascii?Q?2dRecltlnbi3R4yCwZ0aQsedLQxMkGNfZ+TOFuxM4PqiVF7/lvIeTIBnp22S?=
 =?us-ascii?Q?QjAiEihgiuQjQHZZQHFequSCP0h7vyeBL7Rrvu/nv6BDtZoAyik9dyWpjuBS?=
 =?us-ascii?Q?HRO9Dekd9eivMtK4CEat7rTDLZK9w8PyCIpqbt+rzYcqjtcD44Fz+l7cBoM7?=
 =?us-ascii?Q?V4BB/lRNBQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fe9379c-d956-4823-2ed7-08df6041a332
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:38:33.8848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hgh8c2cbF2mo5HuWVVZ/XI4SRpCiTVS1ZboTTA9f+OTFrNk7fuzjWhXDtjwy5RSPcljCu+adtoh1jmCc2U9bVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143

This series fixes unprotected access to the admin virtqueue info while
a virtio type specific driver (e.g. virtio_net) binds to or unbinds
from the PF. It makes every access to admin_vq.info take the admin
virtqueue lock.

The admin virtqueue belongs to virtio-pci, but it is set up and deleted
together with the other virtqueues when the type specific driver binds
or unbinds. The PF stays bound to virtio-pci meanwhile, so
virtio_vfio_pci can still send admin commands for its VFs.
Commit 4199107e3912 ("virtio_pci_modern: treat
vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
that window, which is wrong.

For example, unloading virtio_net from the PF and then stopping a VM
with a VF bound to virtio_vfio_pci sends an admin command to stop the
VF. It uses the freed admin virtqueue and crashes the host. With this
series the command fails with -EIO instead.

Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
the admin virtqueue lock when the queue is deleted, and check it under
the lock before sending a command.

Patch 2 fixes the remaining races with bind and unbind: take the lock
when setting up and cleaning up the queue, so a command can no longer
read admin_vq.info while it is written, or be left pending on a queue
that is about to be deleted.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>

Shahar Shitrit (2):
  virtio_pci: Fix admin virtqueue use-after-free after driver unbind
  virtio_pci: Access the admin virtqueue only under its lock

 drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
 drivers/virtio/virtio_pci_common.h |  2 +-
 drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
 3 files changed, 31 insertions(+), 14 deletions(-)

-- 
2.49.0

