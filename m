Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223912;
	b=MESrS6IZJMSy/WhqNEXnrIHlYlUzU8q4Mql3ky5p4mMtWNiDe27EzLe7SDx/Xp8hLdn/
	 pbSfDTZy/77maejX4fxbYnWOFAkM2BY1F02Wl9BMsBzDuXnVM0y6YH3UJqN7xG6VWnSST
	 WHoBEesBqSnG4aX1uiuBoeaGit3w9naH3n6WwXWRWENwxZ7s3HBPR8TBqTrKc+zfScZlg
	 ByBTY4qijnawj5+Oo/pGHhOD6KimGWYLo2J03HjAQxGyYnkCC400xTa+3vdRn2Ba9l/6w
	 qV6UemjqnecQcotUVIh5HDxuf/V4TYrEXmf4T788SD/Tf/AiNK/aHoly8aX28wP/9ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223912;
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
	bh=T+qm205F9Hb2G2DsOyr8KvO/hLQeMEjwa+IFY2Sqyco=;
	b=jlv5QjYNLAGd5wIbmo/pxhJcll200JolaNBRoYWQeEn9tH/eKvFhP0zN5xcmgyNjqq5r
	 KY54BmD4wZbG/YtAK9Gssfb1oCRukQ83d0SpMhJfTWWsu/sR5yhw0Xgr/H1r+I4W3oTmq
	 l/eCBZB1MexOzZNECZWBm8bL1a8PKNVGT9UeF7vx2q8cS7TFlfm9xrRANz3+9JEJjYXiA
	 KVVMIcFlVs5E3BJ5AiTAD3Mmhjxs9/yk7lmUAdQt2ho633KnS45J4rg05HYTTiOdH+Pu6
	 HxGrlUUfhuqWnokkG778Nh7sTNmQjRmJRs3Io/hnBgAsqhRLlzUFsKBURjL1x8i6YtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sfbuXQug;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.9
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012009.outbound.protection.outlook.com [40.93.195.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ABB606A695
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91ABB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sfbuXQug
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nmq16IOtp0P2cbsNBJvmwBuZxAqdg/HQFWsma6/7x6INME16ZlwOZRhcpQug8Ctk2TAJzGFxgL2riEMV07yR2C9R6br+Fu8dGP0hw7p1wM0IrToGVX6myIBLoFttA2iJqkUzAPKvq3X4bGjk2VkpriqHWLiRrf2609OjJSaS9XGvU3ThYOZwgDdHYnujZ74TR/4Y66LhIo9Csx2tOfIGWDt3ZKtoNQWw9rV5tijsajua2i64nW0jhqY6DAqOryxuLuILJTGabU0Oi9dgz8Ejr/5ABQLvTMLShO9yt5ktUG9exDUIHufxTMma1Ze2RtTJV/2ekeRAgRPoncZBtzHZ4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T+qm205F9Hb2G2DsOyr8KvO/hLQeMEjwa+IFY2Sqyco=;
 b=HD8s/Vmfbab11yh3cFjuCEpYfwh1HfcLZhR+M1gtmh6NsnaFyfxck6K5D6KV+Ju8wv4ddCVtMOKsy0JlVWeuxqqYBhNdK0MHz+mLlAt1cSjvosnc1uf3z3ndMoBKGXSO91pOvO0WjWCGybw6RfqK+pts8c0I7Uo0tiUd4/y/BEBluXAFQX3fk5KrgCWIUiEf5Ft84lfQfdbfL7ut0sEdM5upZqdVC8hM9/nAUXKxhhkixGsAmnrFPpA9sTX0UtMAm0xrAgzxKWYqO04cSSsaaZTIO2pBHARnsnbTnghSuKjf79JSjJ68+jmVz/vHzZE2zy92HuPq0lnzzsgnGvw8sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+qm205F9Hb2G2DsOyr8KvO/hLQeMEjwa+IFY2Sqyco=;
 b=sfbuXQugXV+EoLKbl4CWfTuFifLBETO6EhlveflGgQV8y6XGhaZ1vyeqDmw8gMlhoDup/hxBIU1oBoOdbeLCavULBHZFVsiGdu6h3h+w8YnGNDiivbz/ri3atxY1UqShJ/PFoWUrEdeu+oXToUFaE3vXxal0E/FXhwawqzV7XNxy/lObtt5SeNJdqVjIHuDPCr6BWumXCT4Vs4P6QVVaQzpSivablI+MGQTG5wDxLt+Tr3dRILyZWxWuKGe0d6X20EduJqhirJF695RDK1i0tMusxFBDB6zU81BBaofidH8kApcES/50BhxmJavUsRRcBOWdT/ufLONOgFMBG0a2AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:08 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:08 +0000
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
Subject: [PATCH net-next v24 03/14] virtio: Add config_op for admin commands
Date: Wed,  2 Dec 2026 17:04:51 +0200
Message-ID: <20261202150502.3350030-4-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: ea775560-f6a4-4499-2c48-08df5085a7d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	kxJJ0hHS3sG9hDTPQ9X7rJV+zIqyuCqe7YjJxRaaQKnr742de/JIOCq/mSoGeXjEtB6SO/yRVA6OC0Bi4IcxNfdLY9cnOHn/fe21wtjvsgCyfB6d9cNWZ5wUNbNZLhqgnFEcRsk3yXtjO2GXpPNk92eaLQJC99tyPipADHM5FfP6iQdm398WNqWKUWvb4iwsCl1hgkPyk2o3l6UG9aSJfbA/hkJi3ZeC+3fTRyRTEj7qGGrI0vbROQvxARWKvTA31Ewj+kWmvJo2yxDQWY7Dt2B1hiK5ZKZgWFae42DjOomlSCfddJ2nEDFJQPXFbYKeMyhcb9H5n/SqguMquNvS0Up6G0L0M/4nJRjxKCEb39u6WGKb/sHH12UOc7+XxuWToemVSlHWWvFeC9D7KD073D8npB/Epe58bVs2hACSZM3lMN219/0DOwTSJgOSwVzhdBfUtxQmmBsA0yTEuiLXAQd6MfurPBZxU5PskNgz04kPf6s/Y+/K6D4/KJsDSh7RJMO81PDL4IfW2h5OulIbPkT5taF+8//lOFTtfS8ruQLGo0fefQOvQvdzhyK97qkGGYf3+jSKKZP2dgZB2+ER2ycXpyO+aRXzdn5XQeZutAQRs0uFZGZsaFjtmGZ0utEBZLicf0z62f/nwcop/jyy7wvFOm6kM01J/OiJmR5dWCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lbbe0O2GbtN4ejpWQZOqG/lKUlioS3z8tiSIzor8fcj7fvwq5WcY6mGCt4lu?=
 =?us-ascii?Q?nECkX914sQHEIdx1JT9RmOoFAb4/cha+NcaRmnfrYCzjUynQFLLe7yOKMp5D?=
 =?us-ascii?Q?2ZedmDl/aB9qf6v273FwzfNlSVl2dAAeJ/gRXURDrJa4N9kxZt8yG0dwhRdB?=
 =?us-ascii?Q?9442sOBvSWRNWP7aC2SuOQMpIeVXeMpeMP2/Zo766p9U+OD6N81HlGeTP7xB?=
 =?us-ascii?Q?QpQqGlmKKYgSYutbhbQ8XVoW1ogxDptULkP4mHNnENH6HBGjYTG+mQGJzrSy?=
 =?us-ascii?Q?ViT8jJcF0uFrJpqA1W8jJnmjJFtJg1NGAyBrt9Dn25AiacC8/niCBazfDo4z?=
 =?us-ascii?Q?t0lMm/K2BPucnynKJmU6wwKT/noVgCL26udyTYJKMT4aa78omn4WVpuz+XkL?=
 =?us-ascii?Q?Qzq1rwhsY5ar3IinD4M21y3ufBixnGnrqf9J315OUh6GNo5xLankPPYqMU+J?=
 =?us-ascii?Q?OYulQwQwg+uPtC4sWm8aF637gpY+gkBE0+Ub1H64lxB4yDE9X9mAGVhK7Hn0?=
 =?us-ascii?Q?t2x0pdBfzAct4JtaoCp7e76J/B/UjTULCikcqPpK2BQcnGbrnwTsItqCB1wI?=
 =?us-ascii?Q?+WcCtM3Mw6nEDq2dht/V5KUJYqNopKh8vT3PiS3fF3C2kNxE8WC7qfbkSNPD?=
 =?us-ascii?Q?gijbfWhkDXAJLao1+tmknKHVK4ue436i1BGhP++SciLyW7eotMl7CtluP8/Y?=
 =?us-ascii?Q?wdon6Wxb4JzpDRGyb5A1OD5Cs8MtfUuHxCRXz+W5pRVXc6ABQKMi7jHnqSxw?=
 =?us-ascii?Q?acXlx86xvqz/OT3Z7YZDH998eE5q5e/VXterca8Oz9sSaTpLn1W9KGHcs5rJ?=
 =?us-ascii?Q?WrGjIwSAaYBdLnuoH/wCa8wA6jfxD6sGi0DHT23WjXvMMTU2TzdpQoBUvK9W?=
 =?us-ascii?Q?fqSFi5abzeNgUkMqq8JDOTRGKmtw29RYMmlubN36CPPVPUmi/iZqgdzUntny?=
 =?us-ascii?Q?uh8AQ8TkT6axvFu7tJcibF/9snceFYb673jrwP4C/gDjo9UGKLjGpUUmoole?=
 =?us-ascii?Q?gshwA2YVAEUY3vZuYlcna8NGtRFsPwt9EI/Vq0BoQ+tXoqmBVLdpPtDwsjcC?=
 =?us-ascii?Q?juc/757WdSh6AJTn1Xd3T/FMoTqKlUCAQhgzwBr1ctIer4oytlvpVZTEVIKq?=
 =?us-ascii?Q?G1i9EUCQEZiLcP5F8pQQ09bDm2yXLE+Z2bZF10MjXY+mw6fPE0XK8dpX5GzN?=
 =?us-ascii?Q?QFvTAcea/TwD0uP1jQgwMiYvh1vYe7ajhwaCYqY0SNdWZVCStB/U2IK6O69F?=
 =?us-ascii?Q?gG5JUN+7l3pg3upB7hlT/qG9IoRwXc6lj4U57THrlX47ttjVBk0545r1fLEh?=
 =?us-ascii?Q?MGHgrvRLCcT8vyfdcpq6NS9jvdV6tsgUss7ib4oVw9EhnjZN1qX0iyhgTnzF?=
 =?us-ascii?Q?TZIUlO+7IjGRu8Wp+RvzBvMn8wx4jkpxla2SBlR4cvrlGmU0q7kSooCNqVE2?=
 =?us-ascii?Q?+6qUOn3pz3KJgaMXrtYSKPY/H3jJKQHjYnNigluz/HfZjIe1WkeJnBE5UX+t?=
 =?us-ascii?Q?MJq77yxmCfT68HB9IVA+Efb7yqRWucsDj2XQT07MNBJW4L9WwAmV88wveBew?=
 =?us-ascii?Q?BWraR0R63PFKuQsE3wir6qSMOwS5WExJHLPYt9NmeAlTXR5f0BUNLsSjzhBv?=
 =?us-ascii?Q?3BST6Di9iCqmeBrqOyrtoLtqDN8aneu6Zbo7prEYiJP4jQ6qWdV6/zi1IhYl?=
 =?us-ascii?Q?YoNR1Idg61hkxmV04T/hUiWpWvmRKO2LVe/mLe1Kndue5n6Wq1xGFr+eeLLR?=
 =?us-ascii?Q?iC6o1+KOxA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea775560-f6a4-4499-2c48-08df5085a7d8
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:08.8010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ST6PNV/FjBv7yCAwPFhIuRRVCUr6KbdrS1n2WNa22rkdalSOvj8ysI4H55uvxPCPmawRl0aUgkq+uhQhk+H5FA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

This will allow device drivers to issue administration commands.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/virtio/virtio_pci_modern.c |  2 ++
 include/linux/virtio_config.h      | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index d5ab2c11d0842..ceb386ab3a214 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -1254,6 +1254,7 @@ static const struct virtio_config_ops virtio_pci_config_nodev_ops = {
 	.get_shm_region  = vp_get_shm_region,
 	.disable_vq_and_reset = vp_modern_disable_vq_and_reset,
 	.enable_vq_after_reset = vp_modern_enable_vq_after_reset,
+	.admin_cmd_exec = vp_modern_admin_cmd_exec,
 };
 
 static const struct virtio_config_ops virtio_pci_config_ops = {
@@ -1274,6 +1275,7 @@ static const struct virtio_config_ops virtio_pci_config_ops = {
 	.get_shm_region  = vp_get_shm_region,
 	.disable_vq_and_reset = vp_modern_disable_vq_and_reset,
 	.enable_vq_after_reset = vp_modern_enable_vq_after_reset,
+	.admin_cmd_exec = vp_modern_admin_cmd_exec,
 };
 
 /* the PCI probing function */
diff --git a/include/linux/virtio_config.h b/include/linux/virtio_config.h
index 69f84ea85d71a..c816bb6ddb474 100644
--- a/include/linux/virtio_config.h
+++ b/include/linux/virtio_config.h
@@ -108,6 +108,14 @@ struct virtqueue_info {
  *	Returns 0 on success or error status
  *	If disable_vq_and_reset is set, then enable_vq_after_reset must also be
  *	set.
+ * @admin_cmd_exec: Execute an admin VQ command (optional).
+ *	vdev: the virtio_device
+ *	cmd: the command to execute
+ *	Returns 0 on success or error status
+ *	May sleep, so process context only. Blocks until the device completes
+ *	the command, or until del_vqs() fails it with -EIO. Returns -EIO if
+ *	the admin VQ is broken. Must only be called after find_vqs() and
+ *	before del_vqs(), as the admin VQ does not exist otherwise.
  */
 struct virtio_config_ops {
 	void (*get)(struct virtio_device *vdev, unsigned offset,
@@ -137,6 +145,8 @@ struct virtio_config_ops {
 			       struct virtio_shm_region *region, u8 id);
 	int (*disable_vq_and_reset)(struct virtqueue *vq);
 	int (*enable_vq_after_reset)(struct virtqueue *vq);
+	int (*admin_cmd_exec)(struct virtio_device *vdev,
+			      struct virtio_admin_cmd *cmd);
 };
 
 /**
-- 
2.49.0

