Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223913;
	b=dNFwuNfdMoDNM/8tss8wnjjDUOBNCcRRdr4fVhh1nsB+vExYxea9uukEWNSG5QB+amTQ
	 +zQEMCBPVJ/sR5ieFS9B6nVq5p1UowBkcKU1H/IFp88Dxfjm018Sy0WsualArqPzpGO6U
	 tAv5ksJItRZD1TNpGfrfOkucBcG5Xn40rrWbjzGgJTmXjHVzGZ2UJmDOcWWfLX+IR8gAn
	 4a4cefc5roLX8Dxl3YQeV7th9XXiEh8Lpp/jOkMx9W+ThYVKIc9m2VZQFvUJkJK5CAldP
	 j5tBajEwvTfn43RlDiAxz3bdBuXx8DvIalRrvMwsMfaccaKuFlHv4mdZ6P6k/hdaJog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223913;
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
	bh=f+kLjx4S87cFeXt61Lpypx5u+psX+qNgJ4pP/5kiR3Q=;
	b=o1tJ3yLcokpntrmtbH53vHSwlh5RGavMBf502CbUMOq6DDLWP2Sia27CUN9HNtzOrgIN
	 Jr6XDcfu02Owtz6Ko20R/cSV7PcSQrAfeH0NhSjFyOpoHULVHsbba/r9pT/L67BsKGro1
	 IWK4MAVj/uscoGXYb2B1SM+Wr2KvdFpyODqVPr3w2zaqkyNRFWs+QQG0DaigSz8uJKe4H
	 cb5p2eOqU1UEZ7YZJmKr0LHXUeCJ1ELbq4nYgQThULhHKrHicT1vijk2TlBejHlnWaO6K
	 gBP9FaRxYgLvuNkNR1flb9AAee/SZSO53UIhM6zlUgd2ihnEoUS+AelJOsJT1DMqtbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pjuKMJw0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D667D606A323
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 15:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D667D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pjuKMJw0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cibxXAPO7GX0kEVf1BpToRyJt8u5AlzmykvQZmNcvvn2MeI0fHQIN1IiaQ7LiWLl64jUyTFnL+9+KtQoP4RVJcptzxa9uOlC+E05hZKF0y84j5ycuiTcUaykVo9FhyBIb0UwdECyM9OoRo5jXBbr1A884T/iWqRq/NAzioxDPoy/1uDRdtAbZ4HiUW9/mQD8C0dGgdAigI4251ue17Jj4QKjsnK2QKSrjrJb58+yEwNPa9NaxOCGjC/seqbiFwJ13RgmMXsrPR4iIxESPc5v3gTMqFR1jbCfKhd+dh/nf6FCtEtsMSBxjmpXGrDdMvx6vmdoVkhpsAOcLKgFh1Zb5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f+kLjx4S87cFeXt61Lpypx5u+psX+qNgJ4pP/5kiR3Q=;
 b=uVBwCQnkWXv4qRyaB6UHK3nJkoJ4p8MR9YkN0bDdyziI9yYM3dbMxwLM5TnqioUeCwkHf5pWvjy5fLmkU6z9xCXr2qHtDatj84IBACutxkzn4IhyOQduhQAAfd8nVqimu5+531WGgGM8LZXPxWFtaUb08v4NrECjvo95LeEt9MajH18v5EsLKh//gbBifQ9wqW39KxXlLf7ebcq7q/RmJYRBp53GYKAnt2jhF59GpZNnq7v/89k7XD8EcgmPQJNnBcP4PKbuElDSDvs/AcqsNq8/HdaMWGkeueDdBTsJNp6Irl5zGshsc9K5CdISUPQQqgjxM6O8U1wRKfaQ0VoOmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f+kLjx4S87cFeXt61Lpypx5u+psX+qNgJ4pP/5kiR3Q=;
 b=pjuKMJw0B5k8feBW3XKpC3E4HHzR1sxDS0lV6/AZW0ObzPPgAMWCd8H5BIBNcImfU3ZQTehkzSTgxheJ1fQqclpk1rgkJcoMbR91S7A4bmELXEBsmpoDNf6ZfouGUCY0N86oJfrx5uSvvhJR694lot8XGbmyZyLyDjfpylqAA5F6RhtoH6GzCBEZYtx3wV4S+okQRhUOX8KZJMuxNvG+PZQgyM2zgyUMYAsm5l7d2Y7q7HoDUwxzSDAy3krF0OP0nmcrKM+DE5qcA3E9Zxt6d1lfcMqimLz+qmtOBgW2IakUOeUKpgQ0ienIYtNZe/Ts4sRacyIvXolgI7Z3xb0+qA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by CH3PR12MB9316.namprd12.prod.outlook.com (2603:10b6:610:1ce::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:05:01 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:05:01 +0000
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
Subject: [PATCH net-next v24 00/14] virtio_net: Add ethtool flow rules support
Date: Wed,  2 Dec 2026 17:04:48 +0200
Message-ID: <20261202150502.3350030-1-shshitrit@nvidia.com>
X-Mailer: git-send-email 2.49.0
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
X-MS-Office365-Filtering-Correlation-Id: 69d6cef9-385b-4fdc-b3ba-08df5085a324
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|10067099003|56012099006|261028144727099003|261022113327099003|261021135927099003|261022075727099003|261102123227099003|261021123027099003|261021133027099003|261022105027099003|261021130227099003|261021121427099003|261022115727099003|261026135527099003|261026130827099003|261026140227099003|261026121527099003|261009223027099003|21046099003|21026099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3Xjs6KQ63cPfpHfWiZDWpz+R47JOPhptwCcuawXhpdbuk777S2WgFBOPJMS/vQ9F1j50CZjsrX9UMHGjY1Y/X2D18bBNLDDuHGBPPX6NfqpCE06qRnbl1rk6FqlvIlycMMQShS7sfgtrhx8lK8KTxipgQ0bO2y1moMQAPru+6ZF7bKWWi3lvTyePoLvoLC3uruLNLC6njjJxgK+OF76w9Fuq7+5ScEy2yfxcVtP/puCThOZ+cgdaDs1i9VyFcirIrwPQSTfwQwi0exL+xbvdGxc4uya0Xo2OM+Sf+6dZu1C4wdTbkmlBgjzj9q+vF2z85zxnexmfZFpVVHjNBkL1n5ox9DVSmom/c+Nds8OogDcy+f5xB4bgjWTdupE6f2D1n2xxOvUkxvUnZbB5Zy9T8rkC1ajJZ27BETtnDRge6fFC1yW59nYp8SfoHiNhHyi0ZZ47L7h7bh1tW2Lv53ei4i/hG8q0I6/260cpaCLeMZ3Mn5+t7i5Dx69vPAV/K5xpjF/zl1sHpRpizZWu5g5bs+G+SAz9nwYu6TRbBIFZfNIG8nIer+7g3Rx6WLmdHRzr0YVkgcl0jYgFY4GUgjIvVJ9gIWMSb8vV6cfgmi3nviu8bwJ9IVaGX877nbSqeASdvbRIwkznnWviQipiJvuCzdumzxjz2mOQqnC3Lt6+d+k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022113327099003)(261021135927099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021133027099003)(261022105027099003)(261021130227099003)(261021121427099003)(261022115727099003)(261026135527099003)(261026130827099003)(261026140227099003)(261026121527099003)(261009223027099003)(21046099003)(21026099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kvRX+xnS4o0e5MojXg1tr5mUXeBTbHpf+ZPpDWr2x64o9VE4O1dtvBMwSCEM?=
 =?us-ascii?Q?PnMYHGiB/PTmmyP8+eSQWTUp+H/KlKkvPTTfiZ6wTFHAhu/Axf0+88zFES/t?=
 =?us-ascii?Q?uVZG2jurVkgN885KYPnoiR4LbM01HqLOKlZ42Pqky7KeTZTmwYRBPz8FaaZV?=
 =?us-ascii?Q?1jbsA7B53Ufsa0Vd//Eez70iENC/5Fq0AjGWf8gqF2Oa9jq7kEm7xV/OFKH7?=
 =?us-ascii?Q?oQY7+tTIpdLJgJiBq+9Y3A3cX9aNZQw5QjRpbZa4WHpeDJOzeezw/D8+7opn?=
 =?us-ascii?Q?k8ApHPaCQoQGTaZUVFQisiOX1rUXMOGj3aKkuCCWdHWTytYQaTdXPP8XEJX6?=
 =?us-ascii?Q?pIxfpiUrO7e4OB1WR7HNNd4uO5/HUs0cpJQ/skbW1dY/ZU470Gm5LqITd0LY?=
 =?us-ascii?Q?pfH3+aIFzYE15efVs9+inHSWLQ7KYZ9C4q/QfoQHhK3AY158nAJaGkiaTVIo?=
 =?us-ascii?Q?3snn4NjvhOChhQ2YCIC3NZ0dk7//5PeCce3ZUKvcPxHegfFqFqJ+nfAuH1Ws?=
 =?us-ascii?Q?3+Kq3e9Rl2YfJZU3oVzM2VVFgjjDwZFsAtArd0Lza9yBq5jX/DPd8bubFDyY?=
 =?us-ascii?Q?TIobMs/oYvrQ71UsEO1o8S7c3m+ztLXl4nJarX32ntsOpSA8N1iMy5OayZ6k?=
 =?us-ascii?Q?5+vBExfRNnUAmWSXKlbq7sFP6dv3hKgcorIsayvxq4cgrZraCNz1xpEIZYIj?=
 =?us-ascii?Q?JF+KaYzGc8RUcb5hErN51NHu08WlEkEvoU7NeSDoROs3Gk9qwiGZaYxms9xE?=
 =?us-ascii?Q?60iCNWE0P53jgbUzYXSv9fcr+fZujpuitLv6A4DhDPdEz6wwTJLaZ1SxC/pL?=
 =?us-ascii?Q?qPn3eX8NGt0m00qsLN8lBybwMTmITNXuv/nmKuGSG+ukOqzt3TGq3bwr9gLn?=
 =?us-ascii?Q?U25RlVroPUg7jD59N2QidngV7bE6yAcot5yoDKY07QrWRC395+CiZANhtvFC?=
 =?us-ascii?Q?7I+MOtV3bSvbZU35Z5nBM6qNXjqmWzjreF/a8Ovc6kgnAB76Fnu4vdFIkLH7?=
 =?us-ascii?Q?SX2NVMoPF0BizkAbvejhcG7iVa5QqfVb27zl71FQoMzMaIIvXgA0FQ5hlRbK?=
 =?us-ascii?Q?JpBvCdLaYuHuVpDa9f4QYCRfSk9dDOVUfIY1NAVnZ3HlJ2Og8uOlKZIdbpVU?=
 =?us-ascii?Q?h3T4ArAlQMfV6KVWRlJP7LUdDj9Pe6PLwq4yWPQZBXznQh+Qz8pXoIkJBAg4?=
 =?us-ascii?Q?E/67mIH3fv+XnkcMDCUMkzSXukNSFyHolUB+0SgYmut1W0FXG2l1ECi3rzOa?=
 =?us-ascii?Q?rPQKP51LRT+tji1rZ3sVZK6iO8DaAHlulUU3hbWL8gYlljGpkyLOp48i9KNe?=
 =?us-ascii?Q?yUB4+0eRffcDOZBOwWQplOPypp6Nw0GpFXVv2vFZA5M6de7+oic4ySzBPX5z?=
 =?us-ascii?Q?T3CyH9Y4mCVMu5nnVEkDkFd1GJVOZ6lGh+v58cef0qbLmEd3vIjoleLRvsiu?=
 =?us-ascii?Q?SHpftPVO5CGgnK4xwRdu8JcMx2YKt1AZBCXuRfJ566L72JaWmV7nI96Pho51?=
 =?us-ascii?Q?sGxk/yLBMtOh4P33Ee80r206Ot2ARbUb7ZjgmDWysFmW4RgRIBzHIaF/Jdcv?=
 =?us-ascii?Q?AvV92Ap9ILXOq1GbyZ9TJbEJmxTMmMHUv5q/ZTjFIutpo2KIpLGvRBrRh5bN?=
 =?us-ascii?Q?Mkr82Gcm5cFtlJe7HHdOdq8cxq0o4Px+KZ6woYtBAAvBKF1ydA4o8/j1xXhB?=
 =?us-ascii?Q?T9BvtGQWpMHl1YevMXAHMlsNs48k6mi6KGeDHiZxhlJ31YTfF+txjoqC1RNa?=
 =?us-ascii?Q?WINGvLsBfw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69d6cef9-385b-4fdc-b3ba-08df5085a324
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:05:01.0232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yPvQl11nganY2y7Z1qWaR16coKHNc+N86teRQNKLDfxoFStyPg+rZK3ya31OtLwGpLRBqVqXgI8SR4VNrjqngQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9316

This series implements ethtool flow rules support for virtio_net using the
virtio flow filter (FF) specification. The implementation allows users to
configure packet filtering rules through ethtool commands, directing
packets to specific receive queues, or dropping them based on various
header fields.

The series starts with infrastructure changes to expose virtio PCI admin
capabilities and object management APIs. It then creates the virtio_net
directory structure and implements the flow filter functionality with
support for:

- Layer 2 (Ethernet) flow rules
- IPv4 and IPv6 flow rules
- TCP and UDP flow rules (both IPv4 and IPv6)
- Rule querying and management operations

Setting, deleting and viewing flow filters, -1 action is drop, positive
integers steer to that RQ:

$ ethtool -u ens9
4 RX rings available
Total 0 rules

$ ethtool -U ens9 flow-type ether src 1c:34:da:4a:33:dd action 0
Added rule with ID 0
$ ethtool -U ens9 flow-type udp4 dst-port 5001 action 3
Added rule with ID 1
$ ethtool -U ens9 flow-type tcp6 src-ip fc00::2 dst-port 5001 action 2
Added rule with ID 2
$ ethtool -U ens9 flow-type ip4 src-ip 192.168.51.101 action 1
Added rule with ID 3
$ ethtool -U ens9 flow-type ip6 dst-ip fc00::1 action -1
Added rule with ID 4
$ ethtool -U ens9 flow-type ip6 src-ip fc00::2 action -1
Added rule with ID 5
$ ethtool -U ens9 delete 4
$ ethtool -u ens9
4 RX rings available
Total 5 rules

Filter: 0
        Flow Type: Raw Ethernet
        Src MAC addr: 1C:34:DA:4A:33:DD mask: 00:00:00:00:00:00
        Dest MAC addr: 00:00:00:00:00:00 mask: FF:FF:FF:FF:FF:FF
        Ethertype: 0x0 mask: 0xFFFF
        Action: Direct to queue 0

Filter: 1
        Rule Type: UDP over IPv4
        Src IP addr: 0.0.0.0 mask: 255.255.255.255
        Dest IP addr: 0.0.0.0 mask: 255.255.255.255
        TOS: 0x0 mask: 0xff
        Src port: 0 mask: 0xffff
        Dest port: 5001 mask: 0x0
        Action: Direct to queue 3

Filter: 2
        Rule Type: TCP over IPv6
        Src IP addr: fc00::2 mask: ::
        Dest IP addr: :: mask: ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff
        Traffic Class: 0x0 mask: 0xff
        Src port: 0 mask: 0xffff
        Dest port: 5001 mask: 0x0
        Action: Direct to queue 2

Filter: 3
        Rule Type: Raw IPv4
        Src IP addr: 192.168.51.101 mask: 0.0.0.0
        Dest IP addr: 0.0.0.0 mask: 255.255.255.255
        TOS: 0x0 mask: 0xff
        Protocol: 0 mask: 0xff
        L4 bytes: 0x0 mask: 0xffffffff
        Action: Direct to queue 1

Filter: 5
        Rule Type: Raw IPv6
        Src IP addr: fc00::2 mask: ::
        Dest IP addr: :: mask: ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff
        Traffic Class: 0x0 mask: 0xff
        Protocol: 0 mask: 0xff
        L4 bytes: 0x0 mask: 0xffffffff
        Action: Drop

---
v2: https://lore.kernel.org/netdev/20250908164046.25051-1-danielj@nvidia.com/
  - Fix sparse warnings
  - Fix memory leak on subsequent failure to allocate
  - Fix some Typos

v3: https://lore.kernel.org/netdev/20250923141920.283862-1-danielj@nvidia.com/
  - Added admin_ops to virtio_device kdoc.

v4:
  - Fixed double free bug inserting flows
  - Fixed incorrect protocol field check parsing ip4 headers.
  - (u8 *) changed to (void *)
  - Added kdoc comments to UAPI changes.
  - No longer split up virtio_net.c
  - Added config op to execute admin commands.
      - virtio_pci assigns vp_modern_admin_cmd_exec to this callback.
  - Moved admin command API to new core file virtio_admin_commands.c

v5:
  - Fixed compile error
  - Fixed static analysis warning on () after macro
  - Added missing fields to kdoc comments
  - Aligned parameter name between prototype and kdoc

v6:
  - Fix sparse warning "array of flexible structures" Jakub K/Simon H
  - Use new variable and validate ff_mask_size before set_cap. MST

v7:
  - Change virtnet_ff_init to return a value. Allow -EOPNOTSUPP. Xuan
  - Set ff->ff_{caps, mask, actions} NULL in error path. Paolo Abini
  - Move for (int i removal hung back a patch. Paolo Abini

v8
  - Removed unused num_classifiers. Jason Wang
  - Use real_ff_mask_size when setting the selector caps. Jason Wang

v9:
  - Set err to -ENOMEM after alloc failures in virtnet_ff_init. Simon H

v10:
  - Return -EOPNOTSUPP in virnet_ff_init before allocing any memory.
    Jason Wang/Paolo Abeni

v11:
  - Return -EINVAL if any resource limit is 0. Simon Horman
  - Ensure we don't overrun alloced space of ff->ff_mask by moving the
    real_ff_mask_size > ff_mask_size check into the loop. Simon Horman

v12: Many comments by MST, thanks Michael. Only the most significant
     listed here:
  - Fixed leak of key in build_and_insert.
  - Fixed setting ethhdr proto for IPv6.
  - Added 2 byte pad to struct virtio_net_ff_cap_data.
  - Use and set rule_cnt when querying all flows.
  - Cleanup and reinit in freeze/restore path.

v13:
  - Add private comment for reserved field in kdoc. Jakub
  - Serveral comments from MST details in patches. Most significant:
	- Fixed bug in ip4, check l3_mask vs mask when setting addrs.
	- Changed ff_mask cap checking to not break on expanded
	  selector types
	- Changed virtio_admin_obj_destroy to return void.
	- Check tos field for ip4.
	- Don't accept tclass field for ip6.
	- If ip6 only flow check that l4_proto isn't set.

v14:
  - Handle virtio_ff_init errors in freeze/restore. MST
  - Don't set proto in parse_ip4/6. The casted struct may not have that
    field, and the proto field was set explicitly anyway. Simon H/AI.

v15:
  - In virtnet_restore_up only call virtnet_close in err path if
    netif_running. AI

v16:
  - Return 0 from virtnet_restore_up if virtnet_init_ff return not
    supported. AI
  - Rebased over removing series to remove delayed refill.

v17:
  - Properly handle unaligned reads/writes. MST
  - Fix use after free if init fails during virtnet_restor. AI
  - Fix memory leak when validating the classifer vs caps fails. AI
  - Added missing includes. MSTA

v18:
  - Validate selector cap lengths, instead of just checking they don't
    exceed a max. AI
  - Add __count_by attribute to flexible arrays in UAPI definitions.
    Paolo A.

v19:
  - Style fixes. AI

v20:
  - Added missing include

v21:
  - Use le64_to_cpu() and BIT_ULL() instead of cpu_to_le64() for cap checking.
  - Don't use __counted_by on flexible array of flexible structs.
  - Replace UAPI header includes with kernel header includes.
  - Add missing includes for linux/types.h and linux/byteorder/generic.h.
  - Clamp the reported action count to the driver-supported maximum.
  - Clamp the reported selector count to the driver-supported maximum.
  - Validate sel->type is not 0.
  - Reduce selectors' count in case selector's type is invalid.
  - Move virtio_device_ready() before virtnet_ff_init() as the flow filter
    initialization requires the device to be in ready state to issue admin
    commands.
  - Remove forward declarations.
  - Validate action is supported before inserting rule.
  - Convert ring_cookie to vq before assigning ff_rule->vq_index.
  - reword a comment.
  - Introduce a new patch that moves flow_type_mask() to include/linux/ethtool.h.
  - Wrap __le32 limit fields in le32_to_cpu() to avoid sparse warnings.
  - Use put_unaligned() in parse_ip4() to avoid misaligned 32-bit stores on
    strict-alignment architectures.

v22:
  - Reword/fix typo in commit messages.
  - Remove include <uapi/linux/virtio_pci.h> from virtio_net.c.
  - Verify also selectors_per_classifier_limit in virtnet_ff_init().
  - Validate ff->ff_actions->count != 0.
  - Remove WARN_ON_ONCE() and replace -EINVAL with -EPROTO for errors on
    device side.
  - Use ff->ff_mask->count after it was initialized.
  - Add a patch to fix sleeping under spinlock in the admin command path.
  - Document that callers must zero-initialize the capability structure.
  - Convert macro VIRTIO_CAP_IN_LIST to be inline function.
  - Add WARN_ON_ONCE if allocation fails in virtio_admin_obj_destroy().
  - Change VIRTNET_FF_ETHTOOL_GROUP_PRIORITY to be 0.
  - Reject flow rules that require more selectors than the device supports
    (selectors_per_classifier_limit).
  - Report min(rules_limit, rules_per_group_limit) as the effective rule limit,
    since all rules reside in a single group.

v23:
  - Make virtio_admin_obj_destroy() return int instead of void + internal
    WARN_ON_ONCE, so callers can propagate the failure themselves.

v24:
   - Rebase on top of virtio_pci/virtio patches
     ("virtio_pci_modern: move avq cleanup from reset to del_vqs",
     "virtio_pci: drop callback sync on reset" and
     "virtio: synchronize callbacks after device reset").
   - Use cond_resched() instead of cpu_relax() when the admin vq is full.
   - Extend doc of @admin_cmd_exec in include/linux/virtio_config.h.
   - Add module metadata to virtio_admin_commands.c to fix the build with CONFIG_VIRTIO=m.
   - Document that caps in virtio_admin_cap_get() need to be zero-initialized.
   - Return -EINVAL instead of 0 from virtnet_ff_init() when actions' count is 0.
   - Bound the rule location range by min(rules_limit, rules_per_group_limit).
   - Add virtnet_ff_rules_limit() helper for min(rules_limit, rules_per_group_limit).
   - Fix indentation in setup_eth_hdr_key_mask().
   - Use get_unaligned()/put_unaligned() for the IPv6 saddr/daddr copies,
     as the IPv4 path does, since they sit at 2 mod 4 in the byte-packed key/mask buffers.
   - Reject a non-zero h_u.usr_ip4_spec.proto for ip4 rules with -EINVAL.

A comment for Sashiko review in mailing list:
   - Pre-existing issues are not fixed as part of this series.

[Severity: Low]
This isn't a bug, but should the callback suppress further notifications
before deferring?
[SS] The work already disables callbacks and re-enables them under admin_vq.lock. Disabling in the callback would leave them disabled if the work is cancelled in cleanup or del_vq, so I'd rather not add it for a Low-severity optimisation.

[Severity: High]
Should values reported by the device be fatal to probe here?
virtnet_ff_init() returns -EINVAL whenever the device reports any of
groups_limit, classifiers_limit, rules_limit, rules_per_group_limit or
selectors_per_classifier_limit as zero, and -EPROTO from the selector
walk further down when a known selector type has a length other than
get_mask_size(type) or the reply is truncated.  The three kzalloc()s can
also return -ENOMEM.
[SS] device might not support flow filters. However, a device that advertises flow filters with zero limits or a mismatched selector size is broken and we fail probe.

[Severity: Medium]
What happens on the device side when the second or third capability set
fails after this one succeeded?
virtnet_ff_init() commits three capabilities in sequence (resource,
selector, action), but the error labels only free the driver side copies:
[SS] There's no admin command to revoke a driver capability, so there's nothing to roll back with. It's harmless: after a failure ff_supported stays false, so the driver never uses what was granted, and the device clears it on reset.

[Severity: Medium]
Does this need to run with RTNL held?
virtnet_ff_init() issues up to seven admin commands (one cap id list
query, three cap gets, three cap sets), and each one ends in an
uninterruptible wait with no timeout
[SS] RTNL is what serializes vi->ff: it has no lock of its own, and the ethtool rxnfc ops in the later patches access it under RTNL. In probe the netdev is already registered, and virtnet_freeze_down() takes RTNL around ff_cleanup, so the lock in virtnet_restore_up() pairs with it. Dropping it would let ethtool race with ff_init.

[Severity: Medium]
Is WARN_ON_ONCE() the right reporting mechanism for this error, given that
err here is not a kernel invariant?  Looking at virtio_admin_obj_destroy()
in drivers/virtio/virtio_admin_commands.c, err comes from either an
allocation failure or the device-supplied admin command status
[SS] WARN_ON_ONCE() was requested by MST during review. A failed destroy means the driver and device disagree about the object's state, which is what we want to flag. A reset follows teardown, which discards device-side state, so a leftover object shouldn't affect the next probe.

[Severity: Medium]
Can the driver and the device diverge here when the destroy fails?  err is
saved but the xa_erase(), destroy_classifier() and kfree(eth_rule) run
unconditionally, so on failure:
[SS]  Teardown is best effort by design: a failed destroy means the device is misbehaving, so we warn and release the driver state instead of keeping records that can't be recovered. Keeping the rule would also complicate virtnet_ff_cleanup(), which has to free everything unconditionally. Any device state left behind is discarded on reset.

[Severity: Medium]
Where is rules_per_group_limit enforced?  Every ethtool rule is created in
the single ethtool group:
	ff_rule->group_id = cpu_to_le32(VIRTNET_FF_ETHTOOL_GROUP_PRIORITY);
but the id allocation here is bounded only by rules_limit.  On a device that
reports rules_per_group_limit smaller than rules_limit, repeated ethtool -U
insertions keep allocating locations and issuing OBJ_CREATE past the
per-group limit, and the failure then comes back from the device as an opaque
error instead of -ENOSPC.
[SS] The driver only accepts RX_CLS_LOC_ANY (validate_flow_input() rejects explicit locations), so users can't specify rule order and the location-based ordering guarantee doesn't apply. Overlapping rules are resolved by the device.

[Severity: Medium]
Are the installed rules meant to survive a freeze/restore cycle?  This
teardown is reached from the suspend path:

virtnet_freeze_down()
	rtnl_lock();
	virtnet_ff_cleanup(&vi->ff);
	rtnl_unlock();
[SS]  Rules are not preserved across suspend and resume in this series. This could be a follow up.

Comments from internal Sashiko review:
> +int virtio_admin_obj_create(struct virtio_device *vdev,
> +			    u16 obj_type,
> +			    u32 obj_id,
> +			    u16 group_type,
> +			    u64 group_member_id,
> +			    const void *obj_specific_data,
> +			    size_t obj_specific_data_size)
> +{
[ ... ]
> +	obj_create_data->hdr.type = cpu_to_le16(obj_type);
> +	obj_create_data->hdr.id = cpu_to_le32(obj_id);
> +	memcpy(obj_create_data->resource_obj_specific_data, obj_specific_data,
> +	       obj_specific_data_size);
Can this memcpy trigger undefined behavior if callers pass NULL for
obj_specific_data and 0 for obj_specific_data_size? In C, passing a NULL
pointer to memcpy is undefined behavior even if the size is 0, which could
cause UBSAN splats.

[SS] It's the caller responsibly not to pass NULL. Current callers don't pass NULL.

> +	sg_init_one(&data_sg, data, data_size);
> +
> +	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE);
> +	cmd.group_type = cpu_to_le16(group_type);
> +	cmd.group_member_id = cpu_to_le64(group_member_id);
> +	cmd.data_sg = &data_sg;
> +
> +	err = vdev->config->admin_cmd_exec(vdev, &cmd);
This isn't a bug introduced by this patch, but does this execution path sleep
while holding a spinlock with interrupts disabled?
If this calls into virtqueue_exec_admin_cmd() (for example via
vp_modern_admin_cmd_exec()), the call chain looks like:
virtqueue_exec_admin_cmd()
    spin_lock_irqsave(&admin_vq->lock, flags);
    virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
Since GFP_KERNEL allows direct reclaim and sleeping, can this cause a deadlock
or trigger a BUG if the virtqueue falls back to allocating indirect descriptors?

[SS] Right, but not related to this series. Can introduce a fix in a different patch.

> +void virtio_admin_obj_destroy(struct virtio_device *vdev,
> +			      u16 obj_type,
> +			      u32 obj_id,
> +			      u16 group_type,
> +			      u64 group_member_id)
> +{
> +	struct virtio_admin_cmd_resource_obj_cmd_hdr *data;
> +	struct virtio_admin_cmd cmd = {};
> +	struct scatterlist data_sg;
> +	int err;
> +
> +	if (!vdev->config->admin_cmd_exec)
> +		return;
> +
> +	data = kzalloc(sizeof(*data), GFP_KERNEL);
> +	if (!data)
> +		return;
If this kzalloc() fails, does this function return without sending the
destroy command to the hardware?
Since the return type is void, the caller has no way to detect this failure
and will likely free its local software tracking objects. Will this leave
the physical device and software tracking structures permanently
desynchronized, leaking the object on the virtio device?

[SS] Not much to do here. There could be a firmware error also,
     and then what we do? Destroy flow is best effort.

> +			break;
> +
> +		if (sel->length != get_mask_size(sel->type) ||
> +		    test_and_set_bit(sel->type, &sel_types)) {
> +			WARN_ON_ONCE(true);
Is it safe to use WARN_ON_ONCE() for validating device input? A malicious
or buggy virtio device could intentionally trigger this by providing an
invalid length or duplicate selector types, potentially leading to a kernel
panic if panic_on_warn is enabled. Would it be better to just return the
error without the warning?
> +			err = -EINVAL;
> +			goto err_ff_action;
> +		}
> +		real_ff_mask_size += sizeof(struct virtio_net_ff_selector) + sel->length;
> +		if (real_ff_mask_size > ff_mask_size) {
> +			WARN_ON_ONCE(true);
Similarly, could this WARN_ON_ONCE() be triggered by a malicious device
providing a larger size than expected, leading to a panic if panic_on_warn
is enabled?

[SS] These WARN_ON_ONCE() were requested by MST during review.

[ ... ]
> +static const struct ethtool_ops virtnet_ethtool_ops = {
[ ... ]
> +	.get_rxfh_fields = virtnet_get_hashflow,
> +	.set_rxfh_fields = virtnet_set_hashflow,
> +	.get_rx_ring_count = virtnet_get_rx_ring_count,
> +	.set_rxnfc = virtnet_set_rxnfc,
> +};
Does this also need an implementation of .get_rxnfc to prevent invalid
channel configurations?
When .get_rxnfc is missing, the ethtool core function
ethtool_get_max_rxnfc_channel() returns -EOPNOTSUPP. This causes
ethtool_check_max_channel() to silently skip validating the new channel
count against active flow rules.
If a user adds a flow rule targeting a specific RX queue, and then reduces
the active RX queues via ethtool -L, virtnet_set_channels() will update
the queue count without checking the active rules stored in
vi->ff.ethtool.rules.
Could this leave hardware rules pointing to disabled queues and cause
silent packet drops?

[SS] .get_rxnfc exists (introduced in a later patch).

> @@ -1258,6 +1259,7 @@ static const struct virtio_config_ops virtio_pci_config_ops = {
>  	.get_shm_region  = vp_get_shm_region,
>  	.disable_vq_and_reset = vp_modern_disable_vq_and_reset,
>  	.enable_vq_after_reset = vp_modern_enable_vq_after_reset,
> +	.admin_cmd_exec = vp_modern_admin_cmd_exec,
>  };
This isn't a bug introduced by this patch, but by exposing this function to
general drivers, can a driver trigger a NULL pointer dereference or
use-after-free?
If a driver calls the newly exposed config->admin_cmd_exec() early in probe
before find_vqs(), or late in remove after del_vqs(),
virtqueue_exec_admin_cmd() unconditionally dereferences admin_vq->info:
    vq = admin_vq->info->vq;
In vp_del_vqs(), the info structure is freed via kfree(info), but
vp_dev->admin_vq.info is never set to NULL, leaving a dangling pointer.

[SS] Current code is written in correct order. Future callers are responsible
     to call this when VQs are initialized.

This isn't a bug introduced by this patch, but does this error path lead to
stack corruption?
In virtqueue_exec_admin_cmd(), if virtqueue_kick() fails, it returns -EIO
without waiting for completion or detaching the exposed buffer:
    if (!virtqueue_kick(vq))
            goto unlock_err;
If the hardware later processes the descriptor and triggers
vp_modern_avq_done(), it will call complete(&cmd->completion). Since the cmd
structure was likely allocated on the caller's stack, this can overwrite
out-of-scope stack memory.

[SS] The vq->broken flag set by virtqueue_notify() causes virtqueue_get_buf()
     to return NULL in vp_modern_avq_done(), so complete() is never called on
     the freed cmd. No stack corruption.

This isn't a bug introduced by this patch, but can this function return an
uninitialized variable?
virtqueue_exec_admin_cmd() returns cmd->ret at the end of the function:
    return cmd->ret;
However, on a successful command execution, vp_modern_avq_done() never
explicitly sets cmd->ret to 0. If a driver allocates struct virtio_admin_cmd
on the stack without zero-initializing it, could this return stack garbage
and erroneously indicate failure?

[SS] cmd is initialized in all callers struct with virtio_admin_cmd cmd = {};

If the device responds with fewer bytes than the driver's provided data
buffer, does this leave the rest of the output buffer uninitialized?
The wrapper discards cmd.result_sg_size without zero-initializing data and
returns 0, which could expose uninitialized memory to callers.

[SS] Caller's responsibility to initialize the buffer.

Second, if virtqueue_add_sgs() returns -ENOSPC, the code loops infinitely
with cpu_relax() without a timeout or sleep:
drivers/virtio/virtio_pci_modern.c:virtqueue_exec_admin_cmd() {
...
		if (ret == -ENOSPC) {
			spin_unlock_irqrestore(&admin_vq->lock, flags);
			cpu_relax();
			goto again;
		}
...
}
Can this soft-lockup the CPU if the virtqueue remains full and the device is
unresponsive?

[SS] Pre-existing, not introduced by this series, and bounded in practice by
     the virtqueue_is_broken() check. Not something to fix here.

Third, if virtqueue_kick() fails, the code jumps to unlock_err without
detaching the buffer from the virtqueue:
drivers/virtio/virtio_pci_modern.c:virtqueue_exec_admin_cmd() {
...
	if (!virtqueue_kick(vq))
		goto unlock_err;
	spin_unlock_irqrestore(&admin_vq->lock, flags);
	wait_for_completion(&cmd->completion);
	return cmd->ret;
unlock_err:
	spin_unlock_irqrestore(&admin_vq->lock, flags);
	return -EIO;
...
}
Does this leave a dangling pointer on the virtqueue?
If the device later processes the command or the virtqueue is torn down,
could it write to the freed heap memory and invoke complete() on a dangling
stack pointer?

[SS] Not a bug. vq->broken prevents complete() from firing.

> +	sg_init_one(&data_sg, data, sizeof(*data));
> +	sg_init_one(&result_sg, caps, cap_size);
> +	cmd.opcode = cpu_to_le16(VIRTIO_ADMIN_CMD_DEVICE_CAP_GET);
> +	cmd.group_type = cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
> +	cmd.data_sg = &data_sg;
> +	cmd.result_sg = &result_sg;
> +
> +	err = vdev->config->admin_cmd_exec(vdev, &cmd);
Similar to virtio_admin_cap_id_list_query above, does this execution discard
cmd.result_sg_size without zeroing the caps buffer, potentially returning
uninitialized memory to the caller on a short response?

[SS] Standard kernel API contract, caller owns the buffer, current callers
     handle it correctly.

> +	data->id = cpu_to_le16(id);
> +	memcpy(data->cap_specific_data, caps, cap_size);
If a caller invokes virtio_admin_cap_set() to enable a capability with no
extra data (cap_size == 0 and caps == NULL), will this unconditionally pass a
NULL pointer to memcpy(), invoking undefined behavior?

[SS] Caller's responsibility.

> +/**
> + * VIRTIO_CAP_IN_LIST - Check if a capability is supported in the capability list
> + * @cap_list: Pointer to capability list structure containing supported_caps array
> + * @cap: Capability ID to check
> + *
> + * The cap_list contains a supported_caps array of little-endian 64-bit integers
> + * where each bit represents a capability. Bit 0 of the first element represents
> + * capability ID 0, bit 1 represents capability ID 1, and so on.
> + *
> + * Return: 1 if capability is supported, 0 otherwise
> + */
> +#define VIRTIO_CAP_IN_LIST(cap_list, cap) \
> +	(!!(1 & (le64_to_cpu(cap_list->supported_caps[(cap) / 64]) >> (cap) % 64)))
Could this macro trigger an out-of-bounds read on the supported_caps array if
a caller passes a cap value greater than VIRTIO_ADMIN_MAX_CAP?
Additionally, could evaluating cap multiple times cause unexpected side effects
if passed an expression like cap++?

[SS] All callers use named cap constants defined in the uapi headers, which are all
     within bounds by construction. Passing side-effecting expressions to macros is
     standard caller responsibility. No fix needed.

>  static void virtnet_ff_cleanup(struct virtnet_ff *ff)
>  {
> +	struct virtnet_ethtool_rule *eth_rule;
> +	unsigned long i;
> +
>  	if (!ff->ff_supported)
>  		return;
>
> +	xa_for_each(&ff->ethtool.rules, i, eth_rule)
> +		destroy_ethtool_rule(ff, eth_rule);
> +
Will this cause user-configured flow filter rules to be permanently lost
across system suspend/resume or device migration?
During suspend, device reset, or device freeze, virtnet_freeze_down() calls
virtnet_ff_cleanup(). This loop iterates over all configured flow rules,
sends the destroy commands to the hardware, and then calls kfree() via
destroy_ethtool_rule(), permanently destroying the software representation of
the rules.
Upon resume, virtnet_restore_up() invokes virtnet_ff_init(), which
initializes the flow filters as completely empty. The driver appears to make
no attempt to retain the software state of the rules during suspend or
replay them to the device during restore, meaning users must manually
recreate all flow filter rules every time the system resumes or the device
is migrated.

[SS] This is intentional for now. Could be a follow up feature.

Signed-off-by: Daniel Jurgens <danielj@nvidia.com>
Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
-- 
2.49.0

