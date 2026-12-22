Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953926;
	b=1EkdXmkaxd5x02eCK7EFiDlT7Te+GvbMf59Jz2wfUQf2xpEcQl3ykUmG0afepvh9YEGd
	 JY1LBlF7KKDGI6F41hoG56dcJZHrWqvC9PBvB4DmTsUTAbbNPoVBQcacquYUlN4/zV3QK
	 QqMLKcZJXeOUAeJBL5Z3KiCj15/ow33jEAPwA/aOJxUZ92VrG2gUvJ9HFlDBp6u04YC2k
	 ZDN1srz1hcuLEZikvjNAJ47AMYFgK/JmvlEZJ3RYHTJckPu/frpW5WWlARC+HfG85zGJ3
	 WfFcRUyQWTtYA4Ae5PRLqCrxt/8RPq3xez8yN9ZBqh9RUk6cZJ2zw1kLuPXv+Semz8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953926;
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
	bh=rR192xGM+XXdkLARxRbky0uJIfFy0KvMLiCnpu4feeQ=;
	b=sgNkk8Uug1vZ9P1vQzeD+ZpRJlcf78xeBbQRvXQwVT/Q/l+JLqI4j+ENycySQatrCRo5
	 08fWczolc+9/F0GuiglxxFsck3HrCMB2nAh4vt7Ai/06p0mT5rJNOjQtwD4DGidY86Obm
	 98m4r34DtSq0DsoY1OJV/TmhEaZyAyC4cN2YdoTQ2Ih9KxN/eDHN+yqCW+07AoEvnfyyg
	 nCTsUYKggSW9rlz3jjtyP73o3VG1qUsqMKtaOhbLJ9zRZim7lveUI5yv8ZSletFVW+Muj
	 TabZg/uLeoTw9gDeNlXzYEI57cr+H3Gw7oIrrRt/kLsiSuLp3unnRDCMCqG0IdIN6+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQ22xkWJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.31
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAABE606A33B
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 15:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAABE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQ22xkWJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gN0PhxidBROO9JV4JecJ8pS2Fdw7S/j6DKq+MS6jfjSIoLDfdBx1mwISRbgocydCZkdacd+YCQ539G6EFKDcGFiSKAZpTrtElO3CLEMg8NtSjcUJAaC6TNXyhJP9HBfC0DHPWDGeLghY1GP1F2hAiUQGxJ1vmcxOq5U81ZTK/e2xh1ltOECL7w7vb45fzBY2lqyx+yTk3c6qCOPvsdwpMmEOYfsevNcDWdhXKtfN037j4VkWmkXrNXrRqJGTEnLWJbX61iwgyX7XienfhpumBzgdDi83J8T8XFWCqlhbHR5tBFBSZLTYtKhkERzzZnIFcm7p1XqwyFJaS1rbGqMxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rR192xGM+XXdkLARxRbky0uJIfFy0KvMLiCnpu4feeQ=;
 b=l+hrpwldRm1ReoXdQzh0Pla/JE6jAKA7s3o5Nji++ZGq7gtcUPyupj5XIKY1LmoZg4CT7IQXHWqj0LQl4xtrfEJzCFDRK4yjZCIpwOU8FZRBUkY6aYm+CW6ODirgdwbveYoBHaRmlyPxn2venBnbN+F/2zX/uIJD2csnOhaYL7Lu7WJGp1Cc/bxjKxoSc8ZMvH0VMFzmBHAvOQVYpj7ro4PhXyueM1Wn1kZXcjGGM1bw1NhigdVO8uPMr6CrtmItq3W/nWH0r+r06RmCNGKEvz7C+6En7n/oZWmPamN0FENeGTahgqF2kfexSWoQ5o/3IGTFjU2s5CuhxsPdjWuFvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rR192xGM+XXdkLARxRbky0uJIfFy0KvMLiCnpu4feeQ=;
 b=oQ22xkWJtH01kYZqs3cdCFdF7eX843if3NkkBdW/jjV41f7/JzEb6vSmxK4k3/ZXtBwKAYg1JcQSBrYftKo0dnl/TjoulDY7MMO676FVMCFgfDB9ScF6C3UvAmjnV7bP0HS5SB/6R0MPFnPq0Z1T+VTIbAMDPEGkKW+Nof8aBbOdobUV2igoIQ+pMQQysjfYs4Y3A+GPSSAXy1Z8XUu6He/7kfjOX2eHp+xK72GgnAwGFG7zqUqGeDW+R4e5M8fCFh7mEr74ppmaxdFT+/MUGKm2qE7Kupe/4Wv8TLsAjJLOAyvreKWRtJXqS1S9BqyOX9OWIYTjg5Z4dAi1bJQnfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:38:39 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:38:39 +0000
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
Subject: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under its lock
Date: Tue, 22 Dec 2026 17:39:07 +0200
Message-ID: <20261222153907.3967572-3-shshitrit@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 877aeaaf-0b36-4007-cd43-08df6041a6b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|11063799006|5023799004|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JuNRjbD1GYVEI4a0qGSUZnDjs7VVDG58DeqIKwpljtMW+UqgRLTDqmVE+g4B9XBbQTpoF/uXtfT9G/XiT2TOQGL8+3z24XdsWXuo/Gxl2Dvala+sb293zVBNnSWvtH4R41pJb9WjIEgFOXCTZ/5+0Kci+jG4zOaUD6zJNrGs2Hpg8vuezWZsRcSqD7HLII2vM1IwcnfFrDsLUk12pf3qBEo82i6Mgf1hlKT5taYtbFeeBRrTz4HZ6Znqos4lnP+SmYXJlGI1umBLyfMEk5D+xMwrAhQpfIbKitKAAPX35YNSCrVDVs0zUFQrL+BfBDFfynkjh2a0bu2Ek/p0CLaxrmpu80delc6lJ4O7KZ9PGxy7IttnP4jfu/WNxPE7cl6aKJ815NHY5dCpLusE1gyiej94wltSDtKRdNnynnJAr+WjMXmEWaEB3wWjaIeohxN3x79euH7ebHyeI+CgBfo+I3PfD4SU3ijiOvpiIett23wnMU+DDEJbxMc64onZw/LSJPebuAiXJmavQwLl51lMUc0gEdXpzcwvbpgRM26IIj8Kc++xcwKKQ3FP1BFGj+gE25N6PIc4k50IpcHpk/pCPDC5jFn1QiOBl3ZlU+Dka4kAFj0H9m+OpKL43tAfZtV3hpt2fxuYDpp9oHXQwWA35L1++gGa9H2WOg+5qEH0XYg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(5023799004)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?99eS7IUiqF1oLF08XWknXWFrl36Tag7ikM3u5zWJVbDBJ2fTpIbFTYFkTan2?=
 =?us-ascii?Q?3I/kOPsWYR40lgRbozU/5CVyQ0PkZXe3I0zf3HR7AL+yS9hIOqpGT1OEpSBp?=
 =?us-ascii?Q?JLEH81vJwc4a7C148b4Lfnt/Dr8NXTVBx2EOyQn9UzD50ng98qnVGV1KXJ9/?=
 =?us-ascii?Q?OI1GCcvJhItNO26fjB7FyGXcEDHDh1qUAQ/m6PhujlQO6EOUmvTJGrbbMi36?=
 =?us-ascii?Q?t+cXr8a0zCrL33/y+upvMlMlf5m2Plwiy/feOW9cOle38tT07kbxwB8z67Qd?=
 =?us-ascii?Q?rjD3FykmH6OiYFN8Jjc6o5ZQ1ivHSWLahvTrJ7hv8OBzCWgZcbFL5sFJZAPb?=
 =?us-ascii?Q?X3cjJK4N2lDzvoimSJFRyt6AHUflzs3yTDt6R7AByhI4N6C73nQ6J07OJpmY?=
 =?us-ascii?Q?zQi3LpYlXuLt4wZ4Yt+ZTFx8N9uQiMCPh0iyVGw0J6MyQ1KvaTpeh4bIP3pK?=
 =?us-ascii?Q?891n7WbsED1LT2BnsCwRpTKV0lNMHk3jKNzxrGZ7ViLKvo92oZCnqOgt8en7?=
 =?us-ascii?Q?9ZLF/6EtXlIgnUBmWeFG9mOKI5wirVLQ1zFTpqhjdETJmuSvEyJ7eRfPMHFA?=
 =?us-ascii?Q?iMSUsNX9P19KC634IcOLV8K5cYnzmFEvu+kHPtSU5puIxhIGjbRZSM7VvcXA?=
 =?us-ascii?Q?YXIR++afFQ5KUnJTc4CG2u3u/MHK5X1LZIgpz0GtgKm05mYKLIzw/mk1oc90?=
 =?us-ascii?Q?bTONGOwRX0Qfhlsy8GmzJPqohSrI0azgTBBKW+6+ZfAYFIMQj9QWLQwFsFQs?=
 =?us-ascii?Q?ra9bK5Vwdgh2uyoPDAFdc5sFcwA9x66CSsIG9CiXV1AdrDGzYt37DcjEbijW?=
 =?us-ascii?Q?K+twVvP+I5dEd0d9OtiGJ++vpfxhx98S86yi17fzmcbUhk5BG15flv4DS8NK?=
 =?us-ascii?Q?m9CeM6ywXEnqJMkk9G1lSxiNsovNG2XZbYi2fwG0vudzdRxAgc7yGP6FvT3g?=
 =?us-ascii?Q?DJ56qFIV/g4LFXFZWVSw4zW3NMiC0wEBBzH/4Ehc/pCGgHt8JfynRBuBkWbk?=
 =?us-ascii?Q?4//D0xdY8unLTgY1C9ObWtS9gOuliQeFhWIzV142uf/83szttK2ovNyZGcQM?=
 =?us-ascii?Q?xP4V26PewzKBs2YAPmLm/1S+WSS6WQ4rjh9L7MARTxZOAN0Tfb2dr+UxNlla?=
 =?us-ascii?Q?1xMuZQqGWLwJAI6vydgKW2GvlPBkIH7jLdcT+jyl1diPa7wrwEb+EXc8rnW9?=
 =?us-ascii?Q?cG/FOqO3R0CcekcFHrAlIChuVLRR3AV/qPZNlVEAHgfQBPhr8zJJjpeZcRP3?=
 =?us-ascii?Q?VXD74knwrTZgB6oB69k5kyc734bBAHKrPT9UrFtmMJ/kbNc7ih3Ylxyv8I1F?=
 =?us-ascii?Q?NPyZucA9RGvtFAuA791Km88pNhyk1pLDSEZ36LoFcfU8shAxZ54U6VJsdbON?=
 =?us-ascii?Q?YbqPtY73ZdEEtE/83VyoFNhjEH0uz15VyTIbNfktDzhlVfc+KzoEzRRso+PC?=
 =?us-ascii?Q?PdZBBRTsCxq7nuT/pKP0P0nrjFVlu0tczEWuAYluesEty8Y/LoKUcHwkL7gz?=
 =?us-ascii?Q?dda0UXdGX3jGFYXwwtirjXmVEuXfGmnmMCJ5y0oJ1XtGJNwN0jISi6WHg0Qe?=
 =?us-ascii?Q?LZOqSFQaVETWPtOeC3BFw7v/vnfzEcpiavYZU9rH9aR1sp2GnrSzs99vLMGx?=
 =?us-ascii?Q?7y4W2M/f+IA96O1ZjbAcaFZAeSuEWJbSqXvx5hE9KBkt14Kdx8eqVPzF3tKq?=
 =?us-ascii?Q?TjUCT3zDwHMXxInDIAgnjYtSJS7kZJ4Svc+DtLuxKDWGJ/58C4+xdGn02KrW?=
 =?us-ascii?Q?KVttyr7Eyg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 877aeaaf-0b36-4007-cd43-08df6041a6b9
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:38:39.7287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uP8a1wWi0s3+evwjoBaXbSM1A3ihzefuefVoX2J6H95osCbaEgO8zb6JGjT771fKp+4u9BuNPKpRb/ttyykLmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143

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
index 806d26dedc8d9..2975463b95c71 100644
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
index 4ce903e7d3a99..b7b581fcc423d 100644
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
index 107f3d868aa79..0638785e2bee8 100644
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

