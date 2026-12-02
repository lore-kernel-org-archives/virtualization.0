Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223947;
	b=CRjlPDCYYZmm5ph/2vi1R7x0JVQyVA/719s0z1+UzCByUamYskDXCgemjf6EQ63+hgyZ
	 OBb7VTGTI57xvAeFunWUyhgHHmUqnIhWRuWwxKHBngeBIivTUohz8jJQymS4JHPRiSd63
	 GJXKEOO2Ab6vTJCX9Gbi1X06oBel7xWvyDZEAIKI5tDLK0gSgDmBG32ebjClY2DXk4V+s
	 Qgil8wkX681X4RxjmavubJaD+oAphID6PSTkK54uRvO/LW8BnbPkBlyobiLLIjBOhbDd+
	 k7bEaNy5OKzO9oXoZlE6zAlATI3MxpanMbusMW1TBnvWaedE9ZTVoMD84zIadb1md1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223947;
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
	bh=1oquZ81b6BxoxoUddYzewsOrhp5Bc2ju6jErrVsxALA=;
	b=Of8tRG3yK6huAD118grbwXDam90sW4Wi8VjvtWZ3lVTD06Z7KIjqbllUMOYQ42rkyipE
	 PejKUjZQm6Kg6IqY1/LybMjcZvJTi+4TkmtDBKLJrb2Pgv4rThNmk+fv6tN8GTvICoeA+
	 UtaynXPII7MUTecAoy+MNswkQpZnkzw9CSbSuhlCuPsxpEA1P3JNE0+b8boHLXa+RzTL2
	 cBxHQDMxMPYjE17kLgX5fvFuZmS8Z0CAtWnxRb5DX44HzvzGZWWv7JfO4k3XNwP1kGnDf
	 kA0CFrDLcXCbNlmKJkUHihofoAbEhKUkWrekkFdY3f08sLHPcI5kgS7Jvq+rSEodzKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Dp81/cBc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.32
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011032.outbound.protection.outlook.com [52.101.52.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8FE606A336
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dp81/cBc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VAOUqzYvufssVhZMlim1heJVnXIO+Swc3kEsCZP4wPQLbWmthFWC/U6eI4T4vFBOq233h5uztaTAwqEK/esEQ0wmzy3QN9RnNAnrp90LToQKjrbNF9/pfdGhisgFvftIrZ7+vjlbrMlovVQ2gp2dmuuiq6vpa3k9OgaSdrG1b3pm1PxtwUhChWhsCjGzjEjZnbleLNfJaH8lW+s2YCs9aEnXbHyAFnqVC7Ztwj5NsyC4u30Tmo35dqo88ZAygcE6x18OgdBRwOkTVIK83TjbtKzX+x3b2qUGiwPmVjEKurJoniBatI66ebg371MZ7zya4gHIlcQP8JJZWBBaJyQoIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1oquZ81b6BxoxoUddYzewsOrhp5Bc2ju6jErrVsxALA=;
 b=cqxt5QUyUCTZNxf4NkEQPiEfsrY4hlXnnzpghlbnUqwd9Mh+qhobAfwMerRRufhOyTuWJ5iENXff/0E5VAEoLm5ewiooB2K7+/o3Z6cM5eWZlni4yiI427dnDIpaxRedNK0O1Msk6zBKKqXJxW26IxC4bliiiWqMORhHk50K1cnfIXUAdkK8lhc2trGmQQAkL71XBmdElXa2uNRJKNLtM+xLbnSNEyBAZ8Pljp4ZSfq0hNqTdVGO9lreh/YrIek8ZJXG1riBa9BUbECO51Sd53wc94YiCoCQWSUUa+NIc0t7YnWfEALig3Tzw+1tG7XyTNj/sw9LaLjb7XsBK8pL8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1oquZ81b6BxoxoUddYzewsOrhp5Bc2ju6jErrVsxALA=;
 b=Dp81/cBcUqDxGw2ET9l3ilMu+kMeuqvBB0Q12x08vx1Ei2kNtFPeSrfvwyC20YKjQAmSgBLPVuy5yypEn3tZpRP1Prx8qAAyACz6Y+AxrrZrdowHSQtTovbIsXss8LvSk1gYTmoPRyPGQDQxrrwa8dMrPP8wsF2DzNKkrwHcFOgGVzRBNhrmH65YBpplACIstswyMDpkQnyQHzib5O+c6C0fTU87lMaH0tY8sKf7F5fLxKykHHqTYjjQh6uVfXXKzavdIjmzi9cEuSvTvElOOjubDYMdVzfEvGGKKs7oOy4cdGXD5O+2yBBfoxu3IjrxR9tt2ltFcwVJ1oMD8K0qyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by CH3PR12MB9316.namprd12.prod.outlook.com (2603:10b6:610:1ce::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:35 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:35 +0000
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
Subject: [PATCH net-next v24 13/14] virtio_net: Add support for TCP and UDP ethtool rules
Date: Wed,  2 Dec 2026 17:05:01 +0200
Message-ID: <20261202150502.3350030-14-shshitrit@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|CH3PR12MB9316:EE_
X-MS-Office365-Filtering-Correlation-Id: 02a170b4-b6c4-450d-aa14-08df5085b77b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022113327099003|261021135927099003|261022075727099003|261102123227099003|261021123027099003|261021133027099003|261022105027099003|261021130227099003|261021121427099003|261022115727099003|261026135527099003|261026130827099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	daew1IX1gcIOkhofP8FrFMNyLEWR+3Y1nnhnPVR3VPH+xwrfOg+kyojfulJ6ydy4Da6ghcqOKZap3wmLLJtDol5c7hyG0f6+lfMBuram1xh/uxjyUDCgt5LLenBwLv/xo0JQxxRavBo8EDWgXWFulBgkIU+UAXq91hexrbVCsVAZp9+C5XA3Fa76OlxKbvGLidrBCn1FSYX5lFO9OkudHJRONb/B2pIZaGT777eFUi5/SnlvSwqstUL3b0cGVPM0j67LYYTjRpbwf5M080xNay3vVJbGIY7G5/VIcB/uR1TgdfOeDOySRE9kfoIUQ8BQEZN1E4UbSOwwOjA2XJfupURSdZH+KVHR9rv9rtSrzVYZ1RRXNUXpwEK787bK4UpkVfLjOPNMj5ptXXiqrP089Jnvt2sJkZFE9rNUUYlr5raOT+q9mcI77OihxhaOYfFnM85iFaRXYJQhJxziSQ/zbbjxKkP9MSVkWdQwXFj08QEKLhbEHxXHfGpVT+O5KKRieH/CZ0py+E3YhyubVrpQFxMNf+jqVPF7PxkPVNuWgMNiMSYZ4Ig+M7g7njGNoTILl1fif+Ocb9gYS474EZKscT8NjQqcj8CBtmST6xGESWe9ly0KeK4iF/Ntv+kQ+9SNpAvnBC6ZlpyjNvhVEX5nBf5NBYQCe9SNtjZHKb1wXFw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022113327099003)(261021135927099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021133027099003)(261022105027099003)(261021130227099003)(261021121427099003)(261022115727099003)(261026135527099003)(261026130827099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S4VR4RnJ89jcfN+L7nHurPiOQXX3ST5VlEhVUcTZcX4loqjDg0gVN4bcHndX?=
 =?us-ascii?Q?RdtlSMVtX/q3EAooEO9YxTvgl4aURxc9EG+ms/H0xp6bnVXeC+jHQi/dZ8FM?=
 =?us-ascii?Q?jI0N0J3pKRKPJuo1O+qh7eaacyzJ1mztUlHdoyS9QYd97JcdKOJydNzqWcB7?=
 =?us-ascii?Q?pd4vJvw7wSuL7gStoxpkYtOGotfRAo1r0EpbrAIdiX6xvBXHSFHDPd9aCP+3?=
 =?us-ascii?Q?luKJMHwpWpABD6ekSgU1fZh0yjSYV5BWPHncqVjSqoqdlVe3arfAESI6HiKc?=
 =?us-ascii?Q?U31im4fcYEdhKCsEWltbO2CX4Jsjl95qtYgJSJeFy0/MGlxQBc4v+cSLO/yt?=
 =?us-ascii?Q?rpCM/GOzEqQJU2QuaW1F9ElIA6XYZE456Hi852zHiZ1b7h0TdInfinRwoI29?=
 =?us-ascii?Q?Ic8O038jSd8X/yH2rlCXicaNMFTctHiggUX9zqzTPMbQUCXnmc4ZUjh9vHy0?=
 =?us-ascii?Q?PWC3ADQ1WzGb5En7DZL5Uny5DhWWmEqkdCPi/aHGMPW+S0PybbathLagvZEt?=
 =?us-ascii?Q?Nm9H6dQzX/+XDu+zVR2tn1v4JWgG78GtgntIPFrP+Cfymla3GRZcDcnB2+/m?=
 =?us-ascii?Q?6vtDG74yc7gjHiDKm9uW088/KQb4Akf/MpU7ONm0MA6qMyaIDdFK9r3eITCk?=
 =?us-ascii?Q?jjxWFMtZiytw9WfFhGbOm+r7VI4cs3XcuqRR0enhh0eRplQdfoD2Ll8G7u45?=
 =?us-ascii?Q?1qGy6yETVnLXUSaXhngEE6JablNtOIQfeHk2ttbAxHcSzZnVipwOaFHeN89n?=
 =?us-ascii?Q?xhzUN+qVU6KKLbZtMXAFezVnIUGGsrfGnF3zg+Lt2DerIomtFfbMUYm5oaHj?=
 =?us-ascii?Q?5o62LyBeTBQ8fgxd0EEB91yNZdn2Ku8tjYewjSGYC/V9E9EyBYp7XNUaJIPI?=
 =?us-ascii?Q?BXYPZa3kal4qypBJeb7/GQwCnxqJZQG+2QdgXvJqcoqAo3XtJHtqI+hRDQKI?=
 =?us-ascii?Q?QDLcxsY6dOapQoJlKSL0zW8Xl+l/ViXaX3DpPz2WnfUnEt0F4FdwVI5q2cQi?=
 =?us-ascii?Q?Cy82aUWaRQUzavOxuKrMoP9NqNlTwx+8qU63tfltRVIDOwv2ynLkSHtnbamT?=
 =?us-ascii?Q?MHqHZdpQZS6MzsGvkYz1H6Bixjyg/x5DvALc4rncI6MCmoIqbKbQxqN7FoRv?=
 =?us-ascii?Q?esdfMb8bEs6Gu3IJNMGhqhl6lXAiMldo8i0qeRM4degrJVkMebQLt6fMOCRX?=
 =?us-ascii?Q?w6oMJgaX/ph0sCnqU0TuwMus1tu+MA5aOYPrnVbfrJl8X37LaZLAGmsOJMir?=
 =?us-ascii?Q?O6LQ6K91w/eOo+KC4kf3np6oQzvi01JxZE1DnREFUHeANNAtsmmALs4miAZ1?=
 =?us-ascii?Q?ZpfPum2M1DEeXtQBFHQ8LL8hijmOyQh7Fo2Fd4iiRjpfYwPPJINeCx9TpUSE?=
 =?us-ascii?Q?fEVAlaDuPtI8kR6/AfPomRCsokJGUIIBe/kWU85gTlvu6Smd6hKKx1/iRDMW?=
 =?us-ascii?Q?i+Pqhvxwr1a9e+rKFJcz/v/4rUyBKRig62h0Brch1TKiwe155iIA/TdmWe8D?=
 =?us-ascii?Q?iKHrxVfCpljoiAdoZ+Ft/HbXHuVcUmoNle9WAt/y8EzpvB86e6SPgi9kwtfk?=
 =?us-ascii?Q?03LinzCu1oHvQoYbeAjBzhSUdxRwkPEt0baDXT9akUJn8S4dszuvfAqlnZUE?=
 =?us-ascii?Q?XaBL4zU4kubdHtG7l40m6nB+Q3LBZMBMCVu3QZ5phwBTCDRGgWabOicmYbQN?=
 =?us-ascii?Q?kzwoC/q4NT8pF9PkgxEgLkacP0OE1bGzfypkVp6+rhSOieZbW8iYArxzy05D?=
 =?us-ascii?Q?xyaRvplAzA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02a170b4-b6c4-450d-aa14-08df5085b77b
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:35.0692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ebhKGk3k74fwAaDBvGVqr2PEe7BBlgMuQNrjUGjmPEcIQVSZgTndM7vdNeL3OPbPTERPo8ICsbp3MTpaLFgACA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9316

From: Daniel Jurgens <danielj@nvidia.com>

Implement TCP and UDP V4/V6 ethtool flow types.

Examples:
$ ethtool -U ens9 flow-type udp4 dst-ip 192.168.5.2 dst-port\
4321 action 20
Added rule with ID 4

This example directs IPv4 UDP traffic with the specified address and
port to queue 20.

$ ethtool -U ens9 flow-type tcp6 src-ip 2001:db8::1 src-port 1234 dst-ip\
2001:db8::2 dst-port 4321 action 12
Added rule with ID 5

This example directs IPv6 TCP traffic with the specified address and
port to queue 12.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Reviewed-by: Parav Pandit <parav@nvidia.com>
Reviewed-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>=
---
 drivers/net/virtio_net.c | 225 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 210 insertions(+), 15 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 814576383514e..6fcc157464f3e 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -31,6 +31,8 @@
 #include <net/ipv6.h>
 #include <net/ip.h>
 #include <uapi/linux/virtio_net_ff.h>
+#include <linux/tcp.h>
+#include <linux/udp.h>
 #include <linux/xarray.h>
 #include <linux/refcount.h>
 #include <linux/unaligned.h>
@@ -5944,6 +5946,52 @@ static bool validate_ip6_mask(const struct virtnet_ff *ff,
 	return true;
 }
 
+static bool validate_tcp_mask(const struct virtnet_ff *ff,
+			      const struct virtio_net_ff_selector *sel,
+			      const struct virtio_net_ff_selector *sel_cap)
+{
+	bool partial_mask = !!(sel_cap->flags & VIRTIO_NET_FF_MASK_F_PARTIAL_MASK);
+	struct tcphdr *cap, *mask;
+
+	cap = (struct tcphdr *)&sel_cap->mask;
+	mask = (struct tcphdr *)&sel->mask;
+
+	if (get_unaligned(&mask->source) &&
+	    !check_mask_vs_cap(&mask->source, &cap->source,
+			       sizeof(cap->source), partial_mask))
+		return false;
+
+	if (get_unaligned(&mask->dest) &&
+	    !check_mask_vs_cap(&mask->dest, &cap->dest,
+			       sizeof(cap->dest), partial_mask))
+		return false;
+
+	return true;
+}
+
+static bool validate_udp_mask(const struct virtnet_ff *ff,
+			      const struct virtio_net_ff_selector *sel,
+			      const struct virtio_net_ff_selector *sel_cap)
+{
+	bool partial_mask = !!(sel_cap->flags & VIRTIO_NET_FF_MASK_F_PARTIAL_MASK);
+	struct udphdr *cap, *mask;
+
+	cap = (struct udphdr *)&sel_cap->mask;
+	mask = (struct udphdr *)&sel->mask;
+
+	if (get_unaligned(&mask->source) &&
+	    !check_mask_vs_cap(&mask->source, &cap->source,
+			       sizeof(cap->source), partial_mask))
+		return false;
+
+	if (get_unaligned(&mask->dest) &&
+	    !check_mask_vs_cap(&mask->dest, &cap->dest,
+			       sizeof(cap->dest), partial_mask))
+		return false;
+
+	return true;
+}
+
 static bool validate_mask(const struct virtnet_ff *ff,
 			  const struct virtio_net_ff_selector *sel)
 {
@@ -5961,11 +6009,47 @@ static bool validate_mask(const struct virtnet_ff *ff,
 
 	case VIRTIO_NET_FF_MASK_TYPE_IPV6:
 		return validate_ip6_mask(ff, sel, sel_cap);
+
+	case VIRTIO_NET_FF_MASK_TYPE_TCP:
+		return validate_tcp_mask(ff, sel, sel_cap);
+
+	case VIRTIO_NET_FF_MASK_TYPE_UDP:
+		return validate_udp_mask(ff, sel, sel_cap);
 	}
 
 	return false;
 }
 
+static void set_tcp(struct tcphdr *mask, struct tcphdr *key,
+		    __be16 psrc_m, __be16 psrc_k,
+		    __be16 pdst_m, __be16 pdst_k)
+{
+	/* mask/key may be unaligned; use memcpy */
+	if (psrc_m) {
+		memcpy(&mask->source, &psrc_m, sizeof(mask->source));
+		memcpy(&key->source, &psrc_k, sizeof(key->source));
+	}
+	if (pdst_m) {
+		memcpy(&mask->dest, &pdst_m, sizeof(mask->dest));
+		memcpy(&key->dest, &pdst_k, sizeof(key->dest));
+	}
+}
+
+static void set_udp(struct udphdr *mask, struct udphdr *key,
+		    __be16 psrc_m, __be16 psrc_k,
+		    __be16 pdst_m, __be16 pdst_k)
+{
+	/* mask/key may be unaligned; use memcpy */
+	if (psrc_m) {
+		memcpy(&mask->source, &psrc_m, sizeof(mask->source));
+		memcpy(&key->source, &psrc_k, sizeof(key->source));
+	}
+	if (pdst_m) {
+		memcpy(&mask->dest, &pdst_m, sizeof(mask->dest));
+		memcpy(&key->dest, &pdst_k, sizeof(key->dest));
+	}
+}
+
 static void parse_ip4(struct iphdr *mask, struct iphdr *key,
 		      const struct ethtool_rx_flow_spec *fs)
 {
@@ -6011,12 +6095,26 @@ static void parse_ip6(struct ipv6hdr *mask, struct ipv6hdr *key,
 
 static bool has_ipv4(u32 flow_type)
 {
-	return flow_type == IP_USER_FLOW;
+	return flow_type == TCP_V4_FLOW ||
+	       flow_type == UDP_V4_FLOW ||
+	       flow_type == IP_USER_FLOW;
 }
 
 static bool has_ipv6(u32 flow_type)
 {
-	return flow_type == IPV6_USER_FLOW;
+	return flow_type == TCP_V6_FLOW ||
+	       flow_type == UDP_V6_FLOW ||
+	       flow_type == IPV6_USER_FLOW;
+}
+
+static bool has_tcp(u32 flow_type)
+{
+	return flow_type == TCP_V4_FLOW || flow_type == TCP_V6_FLOW;
+}
+
+static bool has_udp(u32 flow_type)
+{
+	return flow_type == UDP_V4_FLOW || flow_type == UDP_V6_FLOW;
 }
 
 static int setup_classifier(struct virtnet_ff *ff,
@@ -6157,6 +6255,10 @@ static bool supported_flow_type(const struct ethtool_rx_flow_spec *fs)
 	case ETHER_FLOW:
 	case IP_USER_FLOW:
 	case IPV6_USER_FLOW:
+	case TCP_V4_FLOW:
+	case TCP_V6_FLOW:
+	case UDP_V4_FLOW:
+	case UDP_V6_FLOW:
 		return true;
 	}
 
@@ -6209,6 +6311,12 @@ static void calculate_flow_sizes(struct ethtool_rx_flow_spec *fs,
 			size += sizeof(struct iphdr);
 		else if (has_ipv6(fs->flow_type))
 			size += sizeof(struct ipv6hdr);
+
+		if (has_tcp(fs->flow_type) || has_udp(fs->flow_type)) {
+			++(*num_hdrs);
+			size += has_tcp(fs->flow_type) ? sizeof(struct tcphdr) :
+							 sizeof(struct udphdr);
+		}
 	}
 
 	BUG_ON(size > 0xff);
@@ -6248,7 +6356,8 @@ static void setup_eth_hdr_key_mask(struct virtio_net_ff_selector *selector,
 
 static int setup_ip_key_mask(struct virtio_net_ff_selector *selector,
 			     u8 *key,
-			     const struct ethtool_rx_flow_spec *fs)
+			     const struct ethtool_rx_flow_spec *fs,
+			     int num_hdrs)
 {
 	struct ipv6hdr *v6_m = (struct ipv6hdr *)&selector->mask;
 	struct iphdr *v4_m = (struct iphdr *)&selector->mask;
@@ -6260,28 +6369,100 @@ static int setup_ip_key_mask(struct virtio_net_ff_selector *selector,
 		selector->length = sizeof(struct ipv6hdr);
 
 		/* exclude tclass, it's not exposed directly in struct ipv6hdr */
-		if (fs->h_u.usr_ip6_spec.l4_4_bytes ||
-		    fs->m_u.usr_ip6_spec.l4_4_bytes ||
-		    fs->h_u.usr_ip6_spec.tclass ||
+		if (fs->h_u.usr_ip6_spec.tclass ||
 		    fs->m_u.usr_ip6_spec.tclass ||
-		    fs->h_u.usr_ip6_spec.l4_proto ||
-		    fs->m_u.usr_ip6_spec.l4_proto)
+		    (num_hdrs == 2 && (fs->h_u.usr_ip6_spec.l4_4_bytes ||
+				      fs->m_u.usr_ip6_spec.l4_4_bytes ||
+				      fs->h_u.usr_ip6_spec.l4_proto ||
+				      fs->m_u.usr_ip6_spec.l4_proto)))
 			return -EINVAL;
 
 		parse_ip6(v6_m, v6_k, fs);
+
+		if (num_hdrs > 2) {
+			v6_m->nexthdr = 0xff;
+			if (has_tcp(fs->flow_type))
+				v6_k->nexthdr = IPPROTO_TCP;
+			else
+				v6_k->nexthdr = IPPROTO_UDP;
+		}
 	} else {
 		selector->type = VIRTIO_NET_FF_MASK_TYPE_IPV4;
 		selector->length = sizeof(struct iphdr);
 
-		if (fs->h_u.usr_ip4_spec.l4_4_bytes ||
-		    fs->h_u.usr_ip4_spec.ip_ver != ETH_RX_NFC_IP4 ||
-		    fs->m_u.usr_ip4_spec.l4_4_bytes ||
-		    fs->m_u.usr_ip4_spec.ip_ver ||
-		    fs->h_u.usr_ip4_spec.proto ||
-		    fs->m_u.usr_ip4_spec.proto)
+		if (num_hdrs == 2 &&
+		    (fs->h_u.usr_ip4_spec.l4_4_bytes ||
+		     fs->h_u.usr_ip4_spec.ip_ver != ETH_RX_NFC_IP4 ||
+		     fs->m_u.usr_ip4_spec.l4_4_bytes ||
+		     fs->m_u.usr_ip4_spec.ip_ver ||
+		     fs->h_u.usr_ip4_spec.proto ||
+		     fs->m_u.usr_ip4_spec.proto))
 			return -EINVAL;
 
 		parse_ip4(v4_m, v4_k, fs);
+
+		if (num_hdrs > 2) {
+			v4_m->protocol = 0xff;
+			if (has_tcp(fs->flow_type))
+				v4_k->protocol = IPPROTO_TCP;
+			else
+				v4_k->protocol = IPPROTO_UDP;
+		}
+	}
+
+	return 0;
+}
+
+static int setup_transport_key_mask(struct virtio_net_ff_selector *selector,
+				    u8 *key,
+				    struct ethtool_rx_flow_spec *fs)
+{
+	struct tcphdr *tcp_m = (struct tcphdr *)&selector->mask;
+	struct udphdr *udp_m = (struct udphdr *)&selector->mask;
+	const struct ethtool_tcpip6_spec *v6_l4_mask;
+	const struct ethtool_tcpip4_spec *v4_l4_mask;
+	const struct ethtool_tcpip6_spec *v6_l4_key;
+	const struct ethtool_tcpip4_spec *v4_l4_key;
+	struct tcphdr *tcp_k = (struct tcphdr *)key;
+	struct udphdr *udp_k = (struct udphdr *)key;
+
+	if (has_tcp(fs->flow_type)) {
+		selector->type = VIRTIO_NET_FF_MASK_TYPE_TCP;
+		selector->length = sizeof(struct tcphdr);
+
+		if (has_ipv6(fs->flow_type)) {
+			v6_l4_mask = &fs->m_u.tcp_ip6_spec;
+			v6_l4_key = &fs->h_u.tcp_ip6_spec;
+
+			set_tcp(tcp_m, tcp_k, v6_l4_mask->psrc, v6_l4_key->psrc,
+				v6_l4_mask->pdst, v6_l4_key->pdst);
+		} else {
+			v4_l4_mask = &fs->m_u.tcp_ip4_spec;
+			v4_l4_key = &fs->h_u.tcp_ip4_spec;
+
+			set_tcp(tcp_m, tcp_k, v4_l4_mask->psrc, v4_l4_key->psrc,
+				v4_l4_mask->pdst, v4_l4_key->pdst);
+		}
+
+	} else if (has_udp(fs->flow_type)) {
+		selector->type = VIRTIO_NET_FF_MASK_TYPE_UDP;
+		selector->length = sizeof(struct udphdr);
+
+		if (has_ipv6(fs->flow_type)) {
+			v6_l4_mask = &fs->m_u.udp_ip6_spec;
+			v6_l4_key = &fs->h_u.udp_ip6_spec;
+
+			set_udp(udp_m, udp_k, v6_l4_mask->psrc, v6_l4_key->psrc,
+				v6_l4_mask->pdst, v6_l4_key->pdst);
+		} else {
+			v4_l4_mask = &fs->m_u.udp_ip4_spec;
+			v4_l4_key = &fs->h_u.udp_ip4_spec;
+
+			set_udp(udp_m, udp_k, v4_l4_mask->psrc, v4_l4_key->psrc,
+				v4_l4_mask->pdst, v4_l4_key->pdst);
+		}
+	} else {
+		return -EOPNOTSUPP;
 	}
 
 	return 0;
@@ -6324,6 +6505,7 @@ static int build_and_insert(struct virtnet_ff *ff,
 	struct virtio_net_ff_selector *selector;
 	struct virtnet_classifier *c;
 	size_t classifier_size;
+	size_t key_offset;
 	int num_hdrs;
 	u8 key_size;
 	u8 *key;
@@ -6356,11 +6538,24 @@ static int build_and_insert(struct virtnet_ff *ff,
 	setup_eth_hdr_key_mask(selector, key, fs, num_hdrs);
 
 	if (has_ipv4(fs->flow_type) || has_ipv6(fs->flow_type)) {
+		key_offset = selector->length;
 		selector = next_selector(selector);
 
-		err = setup_ip_key_mask(selector, key + sizeof(struct ethhdr), fs);
+		err = setup_ip_key_mask(selector, key + key_offset,
+					fs, num_hdrs);
 		if (err)
 			goto err_classifier;
+
+		if (has_udp(fs->flow_type) || has_tcp(fs->flow_type)) {
+			key_offset += selector->length;
+			selector = next_selector(selector);
+
+			err = setup_transport_key_mask(selector,
+						       key + key_offset,
+						       fs);
+			if (err)
+				goto err_classifier;
+		}
 	}
 
 	err = validate_classifier_selectors(ff, classifier, num_hdrs);
-- 
2.49.0

