Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561107;
	b=fBq2veHmyMOooRmZLN9izriJbuaaiwzbfbMf9ZLPboC3zbpwIUWVpQRuQKJcG+iSG3GG
	 +g1d9w9BpUhAog+oNMSa4tBwxyatq7qcoGFbePimH9959SnySw4tdZPvUeL5JedU1W9qm
	 yVXBQykeGsueF3MFJjfjgEl9mEV/dDgtWxPIq1w2WWxCNzC3g6jYgiGJoPxezTJsRCoYR
	 sqT83yK69BvMnNeBGIWubDAXuKdCSQPxV8eXkwFXbT9lMKAdrsjlKf9daFglcCuWh4Yfb
	 u5+inMmo0nqCaG1HrTIpmW8/YMqQGjmJ0KhCIZT+SPpAYcWKiez57NU129MzxAhpYHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561107;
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
	bh=SJJQE6uB7Ms96s+g27nThA4ULqxoiTwtSyh5RiNvknw=;
	b=hCfAX+eDvYnJw2YSwtt7UX8VVSabQA4PWy3L3ijINeQb/xYMvoU9seHvmZSCuGUKjv84
	 QDDUiCZcF81IEJo1Zmiu7413oa/UUqMekZshy2q+pRgt/qq2w28Z9ZTCx5moRad6rdImz
	 OjZf95fUDocDjE1aNcNTfrKWQEvOD8Rk+yI0h7EZ45efwE3DDB8K8NZOz5ie6i7rxxWh8
	 1fcQ54t7G6/M6q68sRYRHOeRABpPMnI5/vm28DYTdlagXzrDhNMsdWENoK62/jiWzHmkG
	 InIHKBP3pcxfii8U5rx2V9ZNNcAVza1aUOS2rEgA7ijXM3qt3LU9v4ftCPAH/8yY3wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ibx3Zou4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.50
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010050.outbound.protection.outlook.com [52.101.46.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B186606A696
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 16:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B186606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ibx3Zou4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wEihyeexnP7bWIQ3RmBnuI3bWgPdMXdyniuOqrcOyDhjj5Km+FCgTW3tLiV9E5Meh7jzozYqHLaXDUSCFrp2y/k1wmX26U4oqb5/ywmNeHmdMRazw8i8LeNbmVFVwBjc8aTimtSW7bU+aR9fXKJ6rScyXyHlTegas8cZ4GEkgOTMqHemlwsEFeT2lAYbTcBcrxvNl1zAKLtBmnZfayXf7QQ3SoisWy64l299k2VqEkfOnX0vrCpbuoZABvWRPbavWw+qd36Y5kskXVJhI3auaL3NBtZN8lleWB9wS30qb78lz0Im7qdEyxeewpM3oUhvqRkz9bOMFtpoJqCq8/dH5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SJJQE6uB7Ms96s+g27nThA4ULqxoiTwtSyh5RiNvknw=;
 b=wLlX7Hv/41v3mfI09in/2UE+32o2qkTzoUijwntLu0VCJKBpaJh/rCRPsMIpf/4HlylpDZf6V92qNSOZhddELDyYLW5Hq6bPoGrWZ+IwoS9qpbjixzE5VV97obAseW/E0/7hKEAIQZ83D1icSiZ9mz5K7LfM69Winvb2vLjviAs7e70KTGP1SrfTtRTL7rHIrYm7bv00vkzYEeEoqfE/6uoBDoxTrsqV4SfNRIDFuwbxit5pu/myziGnXg6NcJQFW8w1TL2E6XJT/a+xEcejfkH3UgPDbL6dDZiY/tIBnIw+eOuafoBVuCwXH16feLZrOtX9wq4vThRl9ZOLLdNiXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SJJQE6uB7Ms96s+g27nThA4ULqxoiTwtSyh5RiNvknw=;
 b=Ibx3Zou45MqUfDBGt5TD8/LVxYqgFATYgDC0E4Md/EPOre71INBOqu86YnhBCXRF3Bt9cn0RXjs7y1QMTqpJ/2QMd+8h8omjePuZyGpgoV8N2AMdJOQR3eUQhZjKdQ4PnT3ddV0boS/ph4Ms79hlqWXYPp4BVaCcPzh7hKYTqMc7zEpaRapPZSAADyajHfWGDASs8Gt3zDe6ppUFV10y1Dhl50cPsjSzNWjTtnthd7g4lBJ0TafehM0fNVHgtZcO6hJoKigPdEtCFOBcc18frXePbjGXGzFyjdRz0FbDk53ZlaTCKlj06b6iNl8oaOa3Q9+TcKA4nEAkHamwS5ogvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by BL1PR12MB5754.namprd12.prod.outlook.com (2603:10b6:208:391::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 16:18:20 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 16:18:20 +0000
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
Subject: [PATCH v2 0/3] virtio_pci: Lock admin virtqueue info across driver bind and unbind
Date: Tue, 29 Dec 2026 18:19:02 +0200
Message-ID: <20261229161905.37776-1-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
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
X-MS-Office365-Filtering-Correlation-Id: 3ba449f7-9352-4d1c-7b6e-08df65c75ab2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|261223233116899003|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sQdU33GSBCEEE1GBFkN3e/h76qbwmwabApF1CtVnwjlezhqHL/YXDnAGOmoeDiWCnyNWi3vrkk1mtscj+G6qykOh8Rxo49OPpwh6g4m54hFXYHIQZLmVKFHeXcjmAhfsQV/k1HvQPDLDIeIe3Hg/B45Vtp1LoeC9Cq0QLlOw2JHtLcw4qt+iFuG2AillQPpNjMsO/1fx/etwcE7S5s55ot+L2X6LwOGlET5/2OKjJ2y+rieyFNlr0pT3i45ARzIocNhstTEuIKYz0R2hvO9KGuFMVMkn9MXHleSv+qtV5UYbE6TtMh/vs0AvRBkHndI/0X6NmMTogOObjfeTUnRWvrWE7D5HwrS+AVRqcbh2LdIA4RVbzlbjzbqBynSQg1V98+OMBWA9JP0C3x04/lmK2VnWNXE6IwyoBiNe132FxrArdcGX+84Icxu3mOF9SeB2z47ys3R2iOiC72ZUGYbrkPY4e5/9tV9vHKCiAQr2ayqaN0MoWa9eUHPoXsyQht2jOkuRKJD6E/aKUxqpLd1YJRI/ncYlHX+VUpKWvl6qU6d/bmXurTF7IIiVOKsbK0q3L3b52a5W9S67/+tu8UkARCmQVnYkkWgVq1Q4xZszTxS9OL7qo7kJtEHOVRtn91AYlrEnZ1YHz7LekPPvTT9O7YriymHMxb8iJOaLWwMfLLo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pWpCmV8dW8doWwBoF0vyt1M3YL/0wCrgB3AqsPR3B53vPzV1v++IVmekZ+4z?=
 =?us-ascii?Q?91XmVY5msdj7aRlhFBzo9aKlmwP7v7scSifNwfWh6yPvhU+vBfsXbmpOVgy2?=
 =?us-ascii?Q?kXYQqBPyO64mmxa9TMp99Vavr1baBPNRQiJvlO378Rm89u6XfIq/C03VAL/c?=
 =?us-ascii?Q?2rA8ngIHFlW4nfT5AAazmY6My17UB4xpp4NHTi00YJj1lMt/ja1lb/H3rvsq?=
 =?us-ascii?Q?pYhG0PGoaBzUkp51dCfnPVmJcy6lQ4NRKnlOOgjXkg6CKTpRco+X/PiogXwx?=
 =?us-ascii?Q?CCfSHr0IiJcES6iaBcPcT/Oi2iq/WRbts8w+asfp7XAWKELFwE4+4SLiJbN+?=
 =?us-ascii?Q?WDzzxNd1jG1Y2+FpNQ+W5lypLGkt5yGrU4DP8WEYXOT0f+yRe9J16JfeJCSh?=
 =?us-ascii?Q?FoUjulO3rCKs776uzsnZ3uAQDuAYhGzMLeuvBCh7ZL9aADLfYWVsqNerTUR7?=
 =?us-ascii?Q?xYHp99w4YBhokKcxoNbFFARFgMyme85s1lTCRMCJp076ZVhjOFTZnLK5Kvl9?=
 =?us-ascii?Q?ZjZl+Ij0vfvjs88sQZAKYAgKcuxMiuXV5AIaArqVa/KUYIUsiQh86+kx4Bvd?=
 =?us-ascii?Q?kNPq5QiP3m5fbKMfTwbNERlQeO/9N+v+uup4KhII92Yuas2EmgW/db5sv2Vy?=
 =?us-ascii?Q?x6AJqtS+50WRsIAnw3DCyB5/6v7ZlWMqSWZfDbQeREip/CNugq60E0S8FHyO?=
 =?us-ascii?Q?6XAi7iGcMkAZ0x6t/e3xAxxlJCZdSjd0+UxmOeW2xlUaztu0yXI7zDthrxvS?=
 =?us-ascii?Q?/fkWcEMpxDyedNZdBsRh24qGk23t6fU/lGmRhs641/srHQhBPBR8egMtesOq?=
 =?us-ascii?Q?diceUQ5z+zw5P7oSHTNENNJBEPPcnIW5uPVxSKhI9p07sKq7XdIN/iMVI2O1?=
 =?us-ascii?Q?lVYrdJ+s8pP7GzKFkAxHWwInSNcQ/nuXQ2DF1hVXdXsjgB7GFzHkOaOGVn2m?=
 =?us-ascii?Q?M8+7Q3t588eNk4nKW1x6msDtAk0CjZoNremKxM5HG0ifdpqUMp+OhB9eJfQq?=
 =?us-ascii?Q?FLEHoWf7q0MxOHpDkpK51l5oPR/NErdonUJntjqLZRH5kjqGfj/cztQacYtN?=
 =?us-ascii?Q?sv0SNLLR9U9qewDh5xIE+F+aN0e4zUIQxDQGGI6w1sba/U+s0D9fy6QZ2PhX?=
 =?us-ascii?Q?boO+6dcQaYSXhE4pUfHrzjcUy0c51wcUueiIX64qGpw+dq9sRAKj0tkm8xT7?=
 =?us-ascii?Q?pdg/sBzECeGU1Evo4gWqAfHD7Tx6O6XzFFL/R9G/rTmnjCjwSHFCNmOMfYSK?=
 =?us-ascii?Q?JRlLsmq41f7OZu4o8fHN/W1rTy4i/3T048m6o/s9oJvX2av/6lZwqLFiKT0+?=
 =?us-ascii?Q?XX2qWfBkChgk82nBZnYBlq7IORmiw5i9Jmf2GrI9td6WHkQfR9NMGwPf0HRk?=
 =?us-ascii?Q?6K9JoxMyiriI/7KdpJUj2AyDC57FMQVKMtPfZ3z//f6RAfcDmUkWEchzGpH2?=
 =?us-ascii?Q?Y03ggDmTa1pYxempiPBaA7+rFW8z2Js0DDkxhBpW/7nmV7HK0DOKk3t8gqcN?=
 =?us-ascii?Q?l7Sp8dS8yfi/7qyNP9bfRMkDd2iRyxys9wC/TGPU1pXH96luDoy2sVzXh454?=
 =?us-ascii?Q?WZ+1gBYKiN9a5DTJaaaZdbvJ/sIhRuZM1IG2YxXohlkMbrC4Yk1fhxbL1a9Z?=
 =?us-ascii?Q?aW4yMu0dCgqLgHyO/SrXy1Q4cA+hMNMJVMRO01X+IHL7gwkx4md6Pal7feKh?=
 =?us-ascii?Q?utjXz19A5yZyKZmz06UpQCXtBrCnXBKxxFU08i12GYy3wbZTMYdaL4YnKF1j?=
 =?us-ascii?Q?kmwYFaQwzg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ba449f7-9352-4d1c-7b6e-08df65c75ab2
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 16:18:20.5528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bzlo/uyl8uSjPd8kPJL84vE9jGu/XBn7NvPyouObh5ZA+C07d51yB5jLFV42Ce3Z9XDZjtbE3MqW2H1obtpSWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5754

This series fixes unprotected access to the admin virtqueue info while
a virtio type specific driver (e.g. virtio_net) binds to or unbinds
from the PF. It makes every access to admin_vq.info take the admin
virtqueue lock. It also fixes a sleeping allocation done under that
lock.

The admin virtqueue belongs to virtio-pci, but it is set up and deleted
together with the other virtqueues when the type specific driver binds
or unbinds. The PF stays bound to virtio-pci meanwhile, so
virtio_vfio_pci can still send admin commands for its VFs. Commit
4199107e3912 ("virtio_pci_modern: treat vp_dev->admin_vq.info.vq
pointer as static") assumed no VF exists in that window, which is
wrong.

For example, unloading virtio_net from the PF and then stopping a VM
with a VF bound to virtio_vfio_pci sends an admin command to stop the
VF. It uses the freed admin virtqueue and crashes the host. With this
series the command fails with -EIO instead.

Patch 1 fixes a sleeping allocation under the admin virtqueue lock: a
command is added to the queue with GFP_KERNEL while the spinlock is
held with interrupts disabled. Use GFP_ATOMIC instead.

Patch 2 fixes the use-after-free on unbind: clear admin_vq.info under
the admin virtqueue lock when the queue is deleted, and check it under
the lock before sending a command.

Patch 3 fixes the remaining races with bind and unbind: take the lock
when setting up and cleaning up the queue, so a command can no longer
read admin_vq.info while it is written, or be left pending on a queue
that is about to be deleted.

v2:
- Remove net designation.
- Add first patch that fixes a sleep allocation under the admin
  virtqueue lock.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>

Shahar Shitrit (3):
  virtio_pci: Use GFP_ATOMIC under admin virtqueue spinlock
  virtio_pci: Fix admin virtqueue use-after-free after driver unbind
  virtio_pci: Access the admin virtqueue only under its lock

 drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
 drivers/virtio/virtio_pci_common.h |  2 +-
 drivers/virtio/virtio_pci_modern.c | 25 ++++++++++++++-----------
 3 files changed, 32 insertions(+), 15 deletions(-)

-- 
2.49.0

