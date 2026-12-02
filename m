Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223922;
	b=VmdnbvgR/T8oFH7Z+UIVHeV4BvzsW51c1tr66vwYj9+MRz7s3tpLW3f1JiN6fUXLEe23
	 V5pE0WStusaQlS4a9mtoUW6p++s/4n7RpiD+jEqFM8vMW8h5paLPO8wpZAzQXxZ6h2efY
	 6YbggETcUBJ5CV5YqzRWDk6cvV2ODinbBBqdHhUlgIiLVssf7sgb/PyhH09gMn7gQ3Yp7
	 HwFyI/5JU9TSUOBEz9UEurPvKa4+R7tvscoYo1nweEieM4OwkbNh/UB5mwmpCobxGqLIA
	 7l9wpp0rIxZwbx0WoROU3AlOdkrH/s70BbAzhKQpl/CmWKoFkMK8MhZhs58nqXd4t4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223922;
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
	bh=FuOQSncCduS8uamiBLXeg66IRVsPdIHJ0usVbbQ2VIg=;
	b=NtCKH1VAg0Hxrj6nmA92h9Xd6yWHhOEQhpUO7J8M5F8xsrC50j/m9b0vB1k2E3SRe6h7
	 WZ8orb6zcQsHSqGmneHJbYKWcatSGPAvDhoi9uwARCeWk4+qJXLY3aDERd7OFYnCs6XF4
	 uFSyF1E6Rdhnrp7ZvskcCqkFNifc+eDCzNAFSkLjEK9vL+wS2wBupYHr9PN5E2Nmaldl5
	 HmixK5JFXxyV++iCES4f+i0/P4tXUI+f4ulCgpGOLUwpo+B/e8fKHA3IEfAi1kxE61w/7
	 3zU3rD4UWMXRh50RyvvkAnb6YjekhWxS9kW5+Q8DWAJSzByLL35JP+oAZ0IVwphjw+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c6hrkKTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.13
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013013.outbound.protection.outlook.com [40.93.196.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55ED3606A32F
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55ED3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c6hrkKTX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LuU2tepMI4YHO9w3eUYgMY0SMkuBQfvuRq0z2aOSnXpUqhjIcpxdf+g3ciUKtb3AeKugN+RN/mdMQMHiXGW9em78bPJs8k0Kf5hi9VmthgPYyThrdWfjEBbCzLvnhbnYrqBVVqEtutne8+BIY383xyK+akf4SiOwIsgJ4fAHCxFgqYN0m2hT1VDGniMZ58iUesjRDzlERbhjkt3dyeLThP/qjtFejLhrTGUV86pdn+MgbL99Q4WIK0yEHD7qNIqqHQOWxmWp233k6AxtyMutI0TDl098xJt/+Q5E/SVAg0UTrHIGjNRuuYEKeaHoyEHImktr5w4yueXozknyrxUV7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuOQSncCduS8uamiBLXeg66IRVsPdIHJ0usVbbQ2VIg=;
 b=jByPVqYmxSw6IIzKH3BUSvqV4T/6GIZf+4wfe9nxCmRb7zbfYvO7jWyGszA2J52lzZIZ2yCJYF5IkhBLxJ+8WOtK0oTKkJPw66DmX1NxecCJJ6K0X77kYMf8k54uiJE+qhauhXGC1XQ6ZvlHtlSeqhybfApVi3SMETpomY/VZi07qeZywcZx8Xkq3AqdsmCMw4QpEv0sgLHnb2fyRIfhW9HblXxMohSROaoHFDV3y2lk0yp2/5iCCgmpxqYlV8KWAVf4eWYwjHzFyRrha12IDq5cRt5pOTDQOX6fG2FgxkEINCaEkwTklqW2db6rwovOB9ZXAMX9dG94nVp280d5PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuOQSncCduS8uamiBLXeg66IRVsPdIHJ0usVbbQ2VIg=;
 b=c6hrkKTXuBBLFO+Y45tVWFqzy1QDYTxhyeX4TJWJsPGb5cD6j/OuPKCsqhGMsfC7n4EfyOAYr7PqBg7IGbHAY1gfdZf/rC7ATV8U16R+9TFLL1g34QGelAI6TnENkysNl6m1pF5yskFAOtb8M+6za49xDvl6LDBUGQQBO3Mcn1wRgbRaHLtkVEkpHQ73+CpMtyEDAOnsuNJNQjQh+9pbbEtBOpXMCOQ081RjfQoTBZtV8ayXQ9u0lYAziT7k5T7O5aQhUPQg7M1VH1E5bzsPk0UwwzqzYxn7Is8aqH0GfRMo7K0VLvhfDIG0Z8NNLRyoW/v0VZfChT/I8nL8iIQH/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:14 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:14 +0000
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
Subject: [PATCH net-next v24 05/14] virtio: Expose object create and destroy API
Date: Wed,  2 Dec 2026 17:04:53 +0200
Message-ID: <20261202150502.3350030-6-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 745edf4a-304a-45dc-64fa-08df5085ab28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022105027099003|261022075727099003|261021133027099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021135927099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	GMRechzhTeu8oXhwARyECB+WiVrGD7CYpSdKrd06e8j2KD+zKsj7SN4q1SuhSFNPpLBepwcrKYFYR9RLoEF3Tjj/kNdGavyg9bsTelne/8rxye6MNkx1itxAIZaVIlhht5RHGUGtq9NzD2WpZGe5LBatIJZmLuH85uydrUbSDCMOP2LX13jcJAm1kOauHJr6u8hauSctHtOtZAIkVdF+wam6Epm0Dg6+/SSk+je7Ie3jOcYIAXF+vuSLzhAyY4Tg9+IqNOgXwCv5eJ5/8TfswgOnQACWa38LlATeZ8VTgcsShs9C/69kYjn0y4/fNp2UPa+nkVXuwdiyY8zgeHCwnAV47VooqKXvHneJAS5X3tcNGPs5hUAvecR5LJrg9IByO9SFFrUOLrqX6qoJGFNnM3a9nBpA8PS+7qtYwvjZ0GCTYXsvSv5gvBorSXrRMg4qA0JaVTfR8OJfTcX2BI+xIPelhvIDeEuErCG2snL4ooIk8FYRtE6ZbsuGyxipODYOGyQq1VOWSTWzsS682ArhgH4YH87Pi1MvEgHGaoTw6fEcPBYK9pjr5c+OeBnTFO2uzBVuP8OHwz8ABbPhXgImrFAY8oKjbZ4kSuUvSTMJNK5dLDwkiHqHIZQ4sqqrZvemhfdW29TiAegiYiFHG9QD5CgemKPGrP/28E5yb2fjBJ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021133027099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M5171IOAAfFd78VjCf5QRbgoMEVl7P0KZimbH6h6nCJavZK5on9IsaCf3nah?=
 =?us-ascii?Q?M3m6P0IxeJktgCZIF6YzVhLYy8Rgk1F//oSOr6/5a+zY80wI6NFkJBEq4CAT?=
 =?us-ascii?Q?69PAt1MIqjzq+gFptK+kHs2ZF40+0hy9cvMn4wNb+u5o3qInAWI5c+DlAkAa?=
 =?us-ascii?Q?A3VH7sKEeLo+iFCcXQ1uynRdRIXuvOUJ0NC+Og0sAjxlBVU9JYMa1N9CBNdi?=
 =?us-ascii?Q?A/INqSBz47wWEYXA4ynrfsYz/0rKreJoAONO5NjMzL5kDoEqgBWjxaiB8M/o?=
 =?us-ascii?Q?WN/z1aAu3lPXMs9gPDtuntsOB0t+MP0GgTr6pvM3boB5mQtqfsiufKViqZJ2?=
 =?us-ascii?Q?wwSq7Qif6F6IrQuhugH15+cnTRAkjInde1Oee5Itd6//Y961mHCXiR47aY+R?=
 =?us-ascii?Q?RQGdkrMe/kXN97hUKTWj/MxptySg2Zdaz5dCc/5Tb7c3baMwTsAXLrKnQYT4?=
 =?us-ascii?Q?Axn5iwRN5c/4IYfmXccCNwfxxHvutXUnPXlHeMmSt2lz8Zj9rvIHwSwhVmaD?=
 =?us-ascii?Q?nPmc+swnLodtxOjoTIdvlFxhVDQIL6PwhbgKHd+NY0hi/qtzYS0zmV2+22n8?=
 =?us-ascii?Q?goo1jz+lyCDi09Fld/96m0lTyLOo+BjYgPkwZJaHbXyujE8VnPhjobLmTIri?=
 =?us-ascii?Q?kdPiSO6E7NXayi1k5Kf6T/Yh/az9Ma1fOOiVOmMzrwCd2dgPvbUgVZd8bm1H?=
 =?us-ascii?Q?fOaxpKatSuuJVCsyFv7vbVeUy8SoCzMvXr+fJ/RbxliIqnU12J6wfDxPA9oe?=
 =?us-ascii?Q?1Rckqc3p7Trv/W7+p4XVgLQWyCBAVbC125Ea06vFmzq1Mvn7tLoDviBoJIpn?=
 =?us-ascii?Q?F8LBJzVh3BpqH7K7YL/UzBaYa0mVFdspz6NKk6+gWy+wHx5eh++yHgI+Un+M?=
 =?us-ascii?Q?IKY/JGhqbl0d18oaV2+1eb2IWu1QVmkhsr7pTpNXC5+3rOXDJV7LDbuII5z8?=
 =?us-ascii?Q?NUatvM9QxidiaBA43qj4zdcVXM/toH/n8ifiVn9O93n4EIYW5cp/Xn0Q8ZU6?=
 =?us-ascii?Q?e/Up3HDH5iMh84E28ScF5OHLlXoc2X1OufZP5D8JG6V7trQZJXX8syHXVrx+?=
 =?us-ascii?Q?+EsqzXJTgTDkfn3P4KeJv2UK4aOnpBQDKue/5NQ6WwhOIdDdOYpp+sgb8aPU?=
 =?us-ascii?Q?XlcMB8IKCfMMGPoeRjFhvY7rTnP9PjmIAwCxT71ZWbExo0XSGkQ5O+kpqI6I?=
 =?us-ascii?Q?SbjvGSmVl/cLBe+uwwEPZiXtrs/rx+iifesf36jy5Uxe2nauAauD/kWS8f07?=
 =?us-ascii?Q?zvexHDe+Fy0i1+2o5OGVmB6BoOtDHkmUSz1ov00VadfDH9cWj7GRwNou0Uz3?=
 =?us-ascii?Q?VUyZVOcAADlydrzwZpPACW9dUT1nAqMt7SfnZy9U7p4z2x/VMiAq0AHuHXox?=
 =?us-ascii?Q?Z9NSfC4KpMLlsaONso2OsEaNA/CTFGoGWOU33y81B+gahybd4Zj7d6Aj6mw/?=
 =?us-ascii?Q?ShPI0iY2oKYDVkpxh+/hCwWNHn2ingKYWtP5VPfl1y+jvv+ydXQwYwXsRdYE?=
 =?us-ascii?Q?ftecqeB6f90VXEOLTijLcCxBS7GEJ9c07jtUov6pqBeT+x/Ebh0v9Nf9+8Uf?=
 =?us-ascii?Q?tgykuiuQsIlbiYuafoxY0Qtx7vNGgQgY+eNvmzDWMaBP86Gc1D1dfJ0rUIKt?=
 =?us-ascii?Q?6qgH7+2i0C5UwVeTAEA031UhyXuDWj43vtcmW0tadpplNpEuq4FmLt4rrYBW?=
 =?us-ascii?Q?LP0hKVr5S9mkulLmQrqQz9GUEIBtatA9u5AGfbM+RX40BhCPWwur3+WQcljM?=
 =?us-ascii?Q?IOQFdrXGLg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 745edf4a-304a-45dc-64fa-08df5085ab28
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:14.3305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sqv0OfjsQPMNB/1jBqemyJ3NxjatoDEa5zGtZQo0jgnZ38kUD/t1Yu/40xmlxbhjJra5jHp4mQBvRhSbbdZeJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143

From: Daniel Jurgens <danielj@nvidia.com>

Object create and destroy were implemented specifically for dev parts
device objects. Create general purpose APIs for use by upper layer
drivers.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/virtio/virtio_admin_commands.c | 77 ++++++++++++++++++++++++++
 include/linux/virtio_admin.h           | 44 +++++++++++++++
 2 files changed, 121 insertions(+)

diff --git a/drivers/virtio/virtio_admin_commands.c b/drivers/virtio/virtio_admin_commands.c
index d4bf8c48e1d91..c53c26de91975 100644
--- a/drivers/virtio/virtio_admin_commands.c
+++ b/drivers/virtio/virtio_admin_commands.c
@@ -96,5 +96,82 @@ int virtio_admin_cap_set(struct virtio_device *vdev,
 }
 EXPORT_SYMBOL_GPL(virtio_admin_cap_set);
 
+int virtio_admin_obj_create(struct virtio_device *vdev,
+			    u16 obj_type,
+			    u32 obj_id,
+			    u16 group_type,
+			    u64 group_member_id,
+			    const void *obj_specific_data,
+			    size_t obj_specific_data_size)
+{
+	size_t data_size = sizeof(struct virtio_admin_cmd_resource_obj_create_data);
+	struct virtio_admin_cmd_resource_obj_create_data *obj_create_data;
+	struct virtio_admin_cmd cmd = {};
+	struct scatterlist data_sg;
+	void *data;
+	int err;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	if (check_add_overflow(data_size, obj_specific_data_size, &data_size))
+		return -EOVERFLOW;
+
+	data = kzalloc(data_size, GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	obj_create_data = data;
+	obj_create_data->hdr.type = cpu_to_le16(obj_type);
+	obj_create_data->hdr.id = cpu_to_le32(obj_id);
+	memcpy(obj_create_data->resource_obj_specific_data, obj_specific_data,
+	       obj_specific_data_size);
+	sg_init_one(&data_sg, data, data_size);
+
+	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE);
+	cmd.group_type = cpu_to_le16(group_type);
+	cmd.group_member_id = cpu_to_le64(group_member_id);
+	cmd.data_sg = &data_sg;
+
+	err = vdev->config->admin_cmd_exec(vdev, &cmd);
+	kfree(data);
+
+	return err;
+}
+EXPORT_SYMBOL_GPL(virtio_admin_obj_create);
+
+int virtio_admin_obj_destroy(struct virtio_device *vdev,
+			     u16 obj_type,
+			     u32 obj_id,
+			     u16 group_type,
+			     u64 group_member_id)
+{
+	struct virtio_admin_cmd_resource_obj_cmd_hdr *data;
+	struct virtio_admin_cmd cmd = {};
+	struct scatterlist data_sg;
+	int err;
+
+	if (!vdev->config->admin_cmd_exec)
+		return -EOPNOTSUPP;
+
+	data = kzalloc_obj(*data);
+	if (!data)
+		return -ENOMEM;
+
+	data->type = cpu_to_le16(obj_type);
+	data->id = cpu_to_le32(obj_id);
+	sg_init_one(&data_sg, data, sizeof(*data));
+	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_RESOURCE_OBJ_DESTROY);
+	cmd.group_type = cpu_to_le16(group_type);
+	cmd.group_member_id = cpu_to_le64(group_member_id);
+	cmd.data_sg = &data_sg;
+
+	err = vdev->config->admin_cmd_exec(vdev, &cmd);
+	kfree(data);
+
+	return err;
+}
+EXPORT_SYMBOL_GPL(virtio_admin_obj_destroy);
+
 MODULE_DESCRIPTION("Virtio admin command helpers");
 MODULE_LICENSE("GPL");
diff --git a/include/linux/virtio_admin.h b/include/linux/virtio_admin.h
index 43ea2dbd48b7e..087987ebaa0cc 100644
--- a/include/linux/virtio_admin.h
+++ b/include/linux/virtio_admin.h
@@ -86,4 +86,48 @@ int virtio_admin_cap_set(struct virtio_device *vdev,
 			 const void *caps,
 			 size_t cap_size);
 
+/**
+ * virtio_admin_obj_create - Create an object on a virtio device
+ * @vdev: the virtio device
+ * @obj_type: type of object to create
+ * @obj_id: ID for the new object
+ * @group_type: administrative group type for the operation
+ * @group_member_id: member identifier within the administrative group
+ * @obj_specific_data: object-specific data for creation
+ * @obj_specific_data_size: size of the object-specific data in bytes
+ *
+ * Creates a new object on the virtio device with the specified type and ID.
+ * The object may require object-specific data for proper initialization.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the device doesn't support admin
+ * operations or object creation, or a negative error code on other failures.
+ */
+int virtio_admin_obj_create(struct virtio_device *vdev,
+			    u16 obj_type,
+			    u32 obj_id,
+			    u16 group_type,
+			    u64 group_member_id,
+			    const void *obj_specific_data,
+			    size_t obj_specific_data_size);
+
+/**
+ * virtio_admin_obj_destroy - Destroy an object on a virtio device
+ * @vdev: the virtio device
+ * @obj_type: type of object to destroy
+ * @obj_id: ID of the object to destroy
+ * @group_type: administrative group type for the operation
+ * @group_member_id: member identifier within the administrative group
+ *
+ * Destroys an existing object on the virtio device with the specified type
+ * and ID.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the device doesn't support admin
+ * operations, or a negative error code on other failures.
+ */
+int virtio_admin_obj_destroy(struct virtio_device *vdev,
+			     u16 obj_type,
+			     u32 obj_id,
+			     u16 group_type,
+			     u64 group_member_id);
+
 #endif /* _LINUX_VIRTIO_ADMIN_H */
-- 
2.49.0

