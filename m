Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223925;
	b=GAvvLeLGfiX+9UpeIYlnWglAPKsgZxjWAGeMtarOgGHffKnTVrv4dkfAlsw+XGj3pO4g
	 Ee2y/AXAjrJ3kJcfAGVeivaKbzEEuI5UdONB+h+GCzvVd1ssM7jUp9ixLHScPhQnHFnjx
	 oxNvbgkYG1LOCXa/CHoVpSX00Erh94nDTZw1bbhvgoBx2O/zNfyBf6ZNjLMP4uYWX31dw
	 WL2uLKgIKBG0NSkT2xWKIOHL4cBkOlWxvsQXKp3EmR6q0sYW2YUm32S8nyVJKFpmvLG3p
	 4uPH19ySuq2XgaO4KVB7FCZytdvXcAKdSJwMuE1hungx26D8r4nWYxbDK0iEa/J/6NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223925;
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
	bh=gVEMBFtQuRtgoM3cMkqBX1jPVfyVlF8Bh8B3nPGPwrw=;
	b=cn5hzYrulmRKBx499LvSg6MzGDA9C0Zlr2RARkhRIZX49lGblXaiAt95CybPlUCCCR6/
	 MOHDuIlpYTj8bO+a/YKNirQ56MQYPEGyDCzOUlqtCQf4tYKEE0fQh/Y+xEYqwtt0RhysX
	 Ef+pPFu9/C1Lj3j1u7VoasLb519F0mnYEFkz3QIYxS6iOKYeE9ExAF2BB8wi3I7geFrZc
	 XcbFGbY6qTceOoJ6K8G5JFgBisjOG+tF9JBp3l0TkMq7d8ifCZ3VH2e54lQTaz7Acg8h8
	 T6ALhSf9TXiLz4phCJh4jMHGBNnk1Zh3lwu2op+djpX3vOi9aZ6T/nSE2xGRmQX3JHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPyZeOHP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013013.outbound.protection.outlook.com [40.93.196.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CF4606A336
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPyZeOHP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hy/cLxKAq+noIvXa6iF8q9ysY9SHdzjXPaurUGwDtMSWdThRONKax0Ua7AgOm7ytAvLhyovp5PzUy17EiRWDH9fbjG03bN4bheyE/w4g+8pu+YFSYtF7omEwPO7OZVPEaK0ZlMqkKC0mTsnEXhwKQP71+lQog2eJR+fLEU1vx0aibvuwgSD/zrniYdzmYIERoOKggBxT7SBqMYRWOF/KgzpnRCyMZEU6iyf7ssy6IFOQBT66bnKwLNVp8VJaWpV713GIaF4ZQ2rZ6Nnx7IUGBbuJ44RF7A6lM42blOqG7hCGkn/wT1N3pt6lj1PpnzqIjRr1bDJBpmvPrF09XDRqag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gVEMBFtQuRtgoM3cMkqBX1jPVfyVlF8Bh8B3nPGPwrw=;
 b=S3COpVAb0S/iSzMiU1Nj01aKVhDrfkCDjs+h6y/HfO5uhGKXIhv0vx01StWjnef/YoOm3UNtvbgb+Xw0hG/wGKLcPgPzbKcqABanBSUgVI4Vfc8ENWLN3KxUZGiGTeN4Rp//kv/R+5YzDH+BMbwnZIaWLyh+wO6ueDvzkfbxKbViJ19WdzQuxUouXk0di69Nn8G97IfDh9KzL9gDmtPheWtThSzTC6qwRb7gHUWsWo3EHQt+JpBEglyG/YoiKKG3Wuv0pm2V7Fl4haqxIVF/a1hcLddp73IzoMkj1TPn6yHYKyj+r9NlB6A9M2A7qyO3IXou4IPRkfjWmJK530kBTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gVEMBFtQuRtgoM3cMkqBX1jPVfyVlF8Bh8B3nPGPwrw=;
 b=cPyZeOHPBlInUN715TM0ZGPzNAbUHIbSf6yZghr6WpwuMrkBUZvP9kL/boxNXtm+qPoejvARtMMCRv5MKRrQOXMetJgezbZvbToKTVpe1vtphalFuWFRPnma0I0ZbfOYo8J71BtxhlZ7dEjgNdw8xaA2QTTLLZ0acsci1yvtji7vjyccgjdghdcb9DKLJvn9eTZca9XJ5KDG1sn3Ybv8g2Orc+SmUCynVXHiq9HXPDOdnkQwY3J1QP/m5EWKp8tIuqkiMS8FHqVMJDXwzP6kHe8IpGXmWE4zkXVa72Upxq1djGCy1kAQOZXALoddYY6O0/Qg7rfTCFS6eIDU1bEaHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:19 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:19 +0000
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
Subject: [PATCH net-next v24 07/14] virtio_net: Create a FF group for ethtool steering
Date: Wed,  2 Dec 2026 17:04:55 +0200
Message-ID: <20261202150502.3350030-8-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3dea7f0b-4499-457c-43dd-08df5085ae40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jcCfysUtdAGsyIis+AmYra4WbngyczN7j1ImrTng9J8huc6i5t2LOjGqxWQtMBJUlL840kelev2vLZeYkooSUpxLLXtSUQQhAOh4qxaDiuwzi+E16dmbsZIOMSkIhmBJSF2jltQtQiU6C9CiVTHYU5Vl+KYPxNOkN9KiN8pkXbc51abFJ6RyhaHntyYbPcMl4lhObWdD2Leodl2BXh5GZzO/+04THl5Qw5mMmdO+Sb8nEpR6oiAh1VPxpYYScyqzGnuIPsGFsfGqK7vH+tKxWHtvNtZAIA4O+HKI1uBICbYgwU/M6gtNRNFqoCs1Y+pSyRbXwtGkmIP6ni05bPdRNzBjo8SKSBnBhRQP9IydELaWqYcFMTVGW2FfjiOh2ksd6b8ivPPt79HCb6hPHpn/QBNiB5Uz9M5ocPaaX+8G51O4gWTo6sadulYumuy9UxP+nxdu8YvKekFNHiU0sRnsGHM6Gr4Pr58ivEjN3RWXnUqCiZG7bIya6KRNIylD6Zt7p1dYjWWCZk9d4DU7AEEvgkO7BzEv817t4vj6/O+v79I3IykGbBlQ1aXrfPgkLmWdnflDN5XChEWTTXHY4S5xLYRDhYsBUE1GpdpqcThFMHDihjaUB4PhMeu7B8lNh+8yiY4JDwgRdUsP8fiRFoveWrjwN8mPfVEVtJvR5ySq5hE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W3VUyt9JbJxBZ0WU15csJreLCYREbmMMxdshhCfL8KnDc1CnqrzF/N6CdAEg?=
 =?us-ascii?Q?jLnL0p1WQpodE6f4FgURRg7AOJ5xjz1f7PB83U+znfdbp6q9jIxnPGVJMyvn?=
 =?us-ascii?Q?LWE0nBi/Kg9bNZ144+o3TondUSDlKLBte0hMUh1oTSGjCeemTymmgNDqjxHh?=
 =?us-ascii?Q?FovWK4Zs66ysuoRIs91fcr2UN6kUVhGqtaFNLeAD8K7PO8QEmKcACcG/t3bg?=
 =?us-ascii?Q?RBoCs5UMDeUqoLPG06IsX57LlX3UK7fIrkmEvzmuSi4hQW8P2Wa+0G2CCFA7?=
 =?us-ascii?Q?nktvL/Y0tkWccOAmmRov2yoqih1zArvvShnmVPzOc0hTbnPobfLQNzdisjgG?=
 =?us-ascii?Q?ajqjvwoqhO445/KtahRYybwHeMfZMeg/PZkJk2Nni2MvYoza/1oD3DnMAMJz?=
 =?us-ascii?Q?xxApCkjUunLzJQl8RuQ5w1rmS6gT4lXIX8LirSZFnCJWev/kR+7oNHl72eaP?=
 =?us-ascii?Q?D21uIwq1S15oUU1Wkwf2iNV3sPZ06MFBf7BHnvxttZoQf1q9FXtqRk6sHdhX?=
 =?us-ascii?Q?pCbwSrO0loBrsAx+2m+fFyRa3IU15fGouiYXWZbNZcOBgbD/zzBTSSBiAcKI?=
 =?us-ascii?Q?KSYVQFMzy/6wSuZTsFxTkLwnbGFiFh+Fgcm4+aEih3W5YujWKnpYOTXiNHwB?=
 =?us-ascii?Q?hOdy8g1y40G2WVdbvbA+qOLT0xIZszq7eAvQnCCBLyXhwVMbXnd5lj9QVR7m?=
 =?us-ascii?Q?mVbjyqLDLLvUxvVqVSwP6VX7bveyi9Tr4i4EosrvzZYkvZQLKlNYmDuozm8s?=
 =?us-ascii?Q?cf8x7roSA4BQv+8oy4MfOqeS3A8Kw2wkn83MXLsU+edOMXoHR0etLwK7KX/V?=
 =?us-ascii?Q?luuayTA5rSt760nATEPEQ5mzv4XycoW0iwY8vfs/wF2LGdTzLu7M01UzyUK4?=
 =?us-ascii?Q?5M1sOvYnvAMjdWQ5rZbMchxUfKwFB8Pau0khQoTQ3NxUmQhGyQ7j4c2kcdQ1?=
 =?us-ascii?Q?sle7NwheAwPeIrRD5fSWXUomDOwX5FznugylFg0Gi8cl70DrTOiGOx7Uu48b?=
 =?us-ascii?Q?f45wnUuvfUp5PqotOiC279Mu/IR5mg7bvCeIqVBBlxd1+2quZvNceVFC6sby?=
 =?us-ascii?Q?U+Phb73721IjS5yW6EKkdPW4xl0mVnfxHVJheqgl1Ieny44n4FNXMprglmvt?=
 =?us-ascii?Q?5qr6iHvyiDF5KiyANMj5/8I2cmdcuL04rpX+5ulhozsWrPSzmFlIPCxeylWg?=
 =?us-ascii?Q?KmK/AZ+B+UFD20uicmH6PWVehgrM8p5Pxw2twIDKsmEI3Tnala29h5WQ1D77?=
 =?us-ascii?Q?QYdo72TuVYKrNcWLpqAAOnhKcjOnkMdrtzdM6jfhE+mEKo+eWKv2z9j0Yfat?=
 =?us-ascii?Q?dSUvKi/dfB/WwwdsOIQmMlcTdRxMJ7IsQr7W4chbsW+7t9naHslbrcJIFWgY?=
 =?us-ascii?Q?5wP3TdJUxu6PePbUMaINwan6zPcVn8Ilcxmj7ysbb2kTZveVSvqfEsUl8N0h?=
 =?us-ascii?Q?4k8/cs5mycq8y+BXxvdT15l4//tANk7LEJP0i3iO5jnAXmDO7nf2x4IEACZa?=
 =?us-ascii?Q?rJi7CApORQJCKYFwl/sDBUYu9517mwMKwZAwV53NHsIszj+x4vimJ5wPTQmB?=
 =?us-ascii?Q?N1uVkSv6mPPWlOjBBFIwJgt0JMgtHY5yX+GLDBWqtf1DUER2KkjVpLZAQWqj?=
 =?us-ascii?Q?2AdwlJxiL7UKIy/Dnai7SJnWP2P0aUBTfk39xs4R06L10J7uK5u5BM570jVE?=
 =?us-ascii?Q?jebQu2zUChorttMJpmY+Ih2GVIAO/HcHIY3JWWSTLIbFAuzqjtQIQ8UHz/fy?=
 =?us-ascii?Q?HJwHkguYfg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dea7f0b-4499-457c-43dd-08df5085ae40
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:19.5233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MPy5dL/6NyMVY2IEttk1NkPNnGa3RkcqxPBSy6zhHkRvE5QxqsEVJ952trAJvKuwLyprdsnK7u6srkaMXkaCwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

All ethtool steering rules will go in one group, create it during
initialization.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/net/virtio_net.c           | 32 ++++++++++++++++++++++++++++++
 include/uapi/linux/virtio_net_ff.h | 15 ++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 03aea14da492e..d5ca5a4d4378c 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -288,6 +288,9 @@ static const struct virtnet_stat_desc virtnet_stats_tx_speed_desc_qstat[] = {
 	VIRTNET_STATS_DESC_TX_QSTAT(speed, ratelimit_packets, hw_drop_ratelimits),
 };
 
+#define VIRTNET_FF_ETHTOOL_GROUP_PRIORITY 0
+#define VIRTNET_FF_MAX_GROUPS 1
+
 struct virtnet_ff {
 	struct virtio_device *vdev;
 	bool ff_supported;
@@ -5832,6 +5835,7 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
 	size_t ff_mask_size = sizeof(struct virtio_net_ff_cap_mask_data) +
 			      sizeof(struct virtio_net_ff_selector) *
 			      VIRTIO_NET_FF_MASK_TYPE_MAX;
+	struct virtio_net_resource_obj_ff_group ethtool_group = {};
 	struct virtio_admin_cmd_query_cap_id_result *cap_id_list;
 	struct virtio_net_ff_selector *sel;
 	unsigned long sel_types = 0;
@@ -5924,6 +5928,12 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
 		goto err_ff_action;
 	}
 
+	if (le32_to_cpu(ff->ff_caps->groups_limit) < VIRTNET_FF_MAX_GROUPS) {
+		err = -ENOSPC;
+		goto err_ff_action;
+	}
+	ff->ff_caps->groups_limit = cpu_to_le32(VIRTNET_FF_MAX_GROUPS);
+
 	err = virtio_admin_cap_set(vdev,
 				   VIRTIO_NET_FF_RESOURCE_CAP,
 				   ff->ff_caps,
@@ -5969,6 +5979,19 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
 	if (err)
 		goto err_ff_action;
 
+	ethtool_group.group_priority = cpu_to_le16(VIRTNET_FF_ETHTOOL_GROUP_PRIORITY);
+
+	/* Use priority for the object ID. */
+	err = virtio_admin_obj_create(vdev,
+				      VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
+				      VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
+				      VIRTIO_ADMIN_GROUP_TYPE_SELF,
+				      0,
+				      &ethtool_group,
+				      sizeof(ethtool_group));
+	if (err)
+		goto err_ff_action;
+
 	ff->vdev = vdev;
 	ff->ff_supported = true;
 
@@ -5993,9 +6016,18 @@ static int virtnet_ff_init(struct virtnet_ff *ff, struct virtio_device *vdev)
 
 static void virtnet_ff_cleanup(struct virtnet_ff *ff)
 {
+	int err;
+
 	if (!ff->ff_supported)
 		return;
 
+	err = virtio_admin_obj_destroy(ff->vdev,
+				       VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
+				       VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
+				       VIRTIO_ADMIN_GROUP_TYPE_SELF,
+				       0);
+	WARN_ON_ONCE(err);
+
 	kfree(ff->ff_actions);
 	kfree(ff->ff_mask);
 	kfree(ff->ff_caps);
diff --git a/include/uapi/linux/virtio_net_ff.h b/include/uapi/linux/virtio_net_ff.h
index f9e771a0baff1..b0780e49df9f0 100644
--- a/include/uapi/linux/virtio_net_ff.h
+++ b/include/uapi/linux/virtio_net_ff.h
@@ -12,6 +12,8 @@
 #define VIRTIO_NET_FF_SELECTOR_CAP 0x801
 #define VIRTIO_NET_FF_ACTION_CAP 0x802
 
+#define VIRTIO_NET_RESOURCE_OBJ_FF_GROUP 0x0200
+
 /**
  * struct virtio_net_ff_cap_data - Flow filter resource capability limits
  * @groups_limit: maximum number of flow filter groups supported by the device
@@ -88,4 +90,17 @@ struct virtio_net_ff_actions {
 	__u8 reserved[7];
 	__u8 actions[] __counted_by(count);
 };
+
+/**
+ * struct virtio_net_resource_obj_ff_group - Flow filter group object
+ * @group_priority: priority of the group used to order evaluation
+ *
+ * This structure is the payload for the VIRTIO_NET_RESOURCE_OBJ_FF_GROUP
+ * administrative object. Devices use @group_priority to order flow filter
+ * groups. Multi-byte fields are little-endian.
+ */
+struct virtio_net_resource_obj_ff_group {
+	__le16 group_priority;
+};
+
 #endif
-- 
2.49.0

