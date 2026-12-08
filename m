Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722207;
	b=Vb2xtCfrjmyzQ3aLkdJcpgk1SjBTO3v5Ec6uWzRgd0/bXFs1U76EFyHLjPW4PuxM6o3Z
	 g79ycEIExi3aLuhU7aLXGUQ9kZXvPOP5/s8vnXEHZoQ/NFt0Mr+pdmQOf5OZwGFu0NX6x
	 7WZ5hbz0RSGesVx1UbYBSGpQ0i+EX0KrgE6l/1q7V11H222LfydMnNyjHNPaiOED5a4YP
	 hDZn+xqlTjiIC3GJvy86tG/r+Xjr+ylrzvUwPGXpKJiTOc5sPdIy5ziwgLCCs2PiKC7hs
	 fLUiOaTDR5/LnZdDbjSzgTcFzUl+wtSPagdDZ+Uk3m82y8gCMwfMubA+FwMN9aqXPSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722207;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RcvTY8BPBrxQaPOkZpCE5F7dO3svPPPvVFsNKqbVwTU=;
	b=xK2beMegYa45Yt5VLQKNdsw9tnDtjGCdruTsgvzyzuIJrPM+JGypE3M3VC7yszrzZZ6n
	 s0TIG3fZxBR0dXuOrfdyCmrVm4ETMOWnMeu8+ALz1KHHpsgSEYlb2+j0P53EWgkVbl1W9
	 y/U3UGDL1JyniKIIhmlXI8E3MRnaFN8Rq6WCCgUEN6KZNe9d7IscEd0fUChvd8waJ8/o9
	 uUeCPJWN+hX9EPrLdOXIdhDlBWI+1cJPv7ex65kwWfUgoGkCH1vs65aZWz3HXo/OvJJmW
	 oWjBlcj+Tuoa3+Vz0pQQ/0KP89rebGN3Xidz3FLuHbDVuViCdNy3e5+EUQJKSWGRL0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TPoWwFIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.27
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011027.outbound.protection.outlook.com [52.103.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F77606A688
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 09:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F77606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TPoWwFIO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i3wSnOjBdRgpJc9Cn947z+/ZJ/79c/49uK/JLzlhn4K0F/+irEcSRyPBjOI8BYBN7FS9fRhxwL7nF8PR98UBiT6AjvJdXrae3JR2xsrNNLF36eEl446X3zaPgX2kC0zKo2114gpAoSQPPIJ8Zy8wCyidwGIldnX7GVNpb+3an+w+trVZ3oIf/O2QaHCAyh8sIwg7fJ6wWqazN9e2CH/J3W5cDF5R0BrYa5yzruZikA8fRqt/BypUdDqYn8nwjrvGqZC3jq85mBtfBOlsUGuWpzqSbnSWGuoIb9Zo4XmCCrdNisfi+CGRcpYCOzvgfpBSHmb8ByjCuJ0ygWuHzqqzCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RcvTY8BPBrxQaPOkZpCE5F7dO3svPPPvVFsNKqbVwTU=;
 b=ii5D5rZvSteo78B4xp8LpoiYmDugau1hchdAzL1dV/x0POhtdLrcu0l+oc0AmfuZUWzt4cSc6j5/9iRln/q579cEoFvn1sfnJgzXTK7WNn4ccIiVFduw6AHA2qhxx+EoDBYa1Fm+Ya0JX7RcbUeTBJnJ4JjqrfYqhgm+sW6GGHZjdyKm6A6mjUGUKdpO/6kvuowTA1s7oLJRYyGmihkek+U3Fz3hnMNCrI+mOHrfe5Y8WfAbWt7hf+iCPHmxERnuIi/XiJ7iHEkPajJXrgq5nkspPC+kBEzGpizz+vmGR2pbLnretUJqvh7MsEaErCvtTIQcclCXjxNXkkIdMrO1Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RcvTY8BPBrxQaPOkZpCE5F7dO3svPPPvVFsNKqbVwTU=;
 b=TPoWwFIOuXYoLB/NjI99u5pUq95faiPj/qYL+jJh7Zqs+auWtxfIJUw6H44FQXwlnlTRCRBTsrtEcB0RP/opUeUWU+aRJqNzL1MGLecxmYdkwuMxIEfGY1aP/Ztkbk51MnS2Gq3qOR7frHmDIy/07KYJouIDiZmWAxGrg/I1rEcqcXygGWqxqTvgExT0c3oUsgvaWMC8TJwacF2t9jfBsPF240rCBurifwOeufd8X4Pd2QsE8tHilmXAI+9wzkLhzAQ2+5b3OgLU/4f8F0Z5Xj6JCwByaHPPL2L9IAKHUDu3xqfYlfZP36j9Q9SeRb2SMlxfSePDAJvpIWNCe4RGrA==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYRPR01MB16153.jpnprd01.prod.outlook.com (2603:1096:405:2e3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:30:02 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:30:02 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_0/2]_vhost=5Fnet:_do_not_spin_on_TX?=
	=?us-ascii?Q?_errors_that_a_retry_cannot_fix?=
Message-ID:
 <OS3PR01MB10251077C22F2287F08708116E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
In-Reply-To: <20261208033649-mutt-send-email-mst@kernel.org>
References: <20261208033649-mutt-send-email-mst@kernel.org>
Date: Tue, 8 Dec 2026 09:29:54 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0044.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::6)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <4bb82fc1-e736-43d6-acd7-71ccbad329ac@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYRPR01MB16153:EE_
X-MS-Office365-Filtering-Correlation-Id: 51e44903-f16e-4869-b31e-08df550dd5c4
X-MS-Exchange-SLBlob-MailProps:
	5fu/r660v9Mj6U6kz+12O9pZy2TuKGHDv2LIMONApjjYfGaB2pblTBysZR/CwF08BGIkQeMpSwGTMnfslkMdNEZAbKICWqC/gtO4dffg4GUSr/Rnpe3HmzexIKg2IaK02zaHcWiW5KrKgqc/l3spBnlxjNFj456I58pBYp1WHz0J0s6DqhkWvAhaBHprxw/h4J6Oh8Vgqe96XncgMx0mgpPVRbMQ+dUVtpR6yGm4vR0kWClB458kEoFouhLViMTb+Psc4LWm34EWVgSGumkR51cv5NE1oVm+1QuOaV0Opi9nkDhp0l8NgNokyQcFVcSpOjaUgXYkJQNMvaUz4ubpaktAQfzvq8STAV8Tsus31kOYmt/3iqKd6vGsFTNyJR694JQ/9DqRLfJyQuotAg+c8IJAhv1rg3U38tl9p6ECGuRXMApZjZO263yoFGFQY8SB/vkAQH2UsBdio6/z6UphSTyaDSnaywQVxXauyWl9+LJw3R2v7zMZNnzPQXHgh9+dSsei81VU5c1DNs3zJ/wlR8q1JPz/PtcaZgwaaqT8BfYHrmRNYdq44Y4110QOyfXSrer6FDb1B2BkOJrUObGnllK2f4oONkn+iaUetaaYp6xdeFzwsppWzz2is2U65ptL3Ob2hLLHJvIuIyp2r3mbatGUpq2+pb2MriIjf0MwTo5OU0XHQ5kopT6HDWYU6pYulUHseGSXk1WEemfc0q6/9CO0s4yZfmtImLBO6GlUK5k=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|5072599009|51005399006|24021099003|22091999003|25031999004|23021999003|55001999006|24121999003|15080799012|25010399006|8060799015|19110799012|440099028|3412199025|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?ck9xcVRSNHQ3bHM4b1ZGMit4dGpmcVFwRWpudGpQN2FaQUVhYytsUHRyOU5x?=
 =?utf-8?B?R1BQbW8wQlBhaEZPTzkvSTZxbExxK3AwM253UWYzK2FQWUtlWk96TGZYSmJ0?=
 =?utf-8?B?MnRjZVBZTkQ5SzBxYkwrWTM1RXB1VmJ1eTJkdnpMdHhOajNwS05XdUk5TzhP?=
 =?utf-8?B?UWcreU5FZHVUU0hBc040RjVZNGE5YVc2a25MY0xGQWg4OFdYdmhhRzZjMkY2?=
 =?utf-8?B?VHNZbUdPWnB0OGhTNzFqVyttM0lSMW9DVzN6SHZKakU5NVpjUitUV3lReGJ1?=
 =?utf-8?B?eXc0dTEwY05EOVJka2RPWDdyYktsS2V2NE1RSFJPbWFxRm5ZdTVmZVhYVEdv?=
 =?utf-8?B?dHJCMXRtWURNVVNQVEFhTVUrNW84M3VGeWZQV1hITDNYN3h4aVpnNENCTlJq?=
 =?utf-8?B?VUlXc3B2QTJYNWJ3Q1k3QmRJaXZ0SHFTZWtHc0VZMy9CT3BFRGZNSjBBUmw0?=
 =?utf-8?B?V0l6VU1KL254K2JFeFpPMC9taWZCa1VRT0x6ald3cGtXN0dhc3ZaRUtsdFZo?=
 =?utf-8?B?dHRrY1RNQ2sxNHNWZlBZTFJOWEdLUXhsWTg3OGNmRnpPazRnTkg3YVgvRDZl?=
 =?utf-8?B?Z0h6Tnp0RWhDUkxLUFg2UFRzeG05dXE2eGV4eGV1b2l4akt5VGttTmNWU0FQ?=
 =?utf-8?B?a01LbXVDYUptMHNzclQzWGNIUmpwUFBoTnQ2Mk85WDdaZUtVUnVleXhDUHBY?=
 =?utf-8?B?dzlCS0k1MVg0YzJoamZNUFlTblJHM3NQVUxHR3RGV1B1NjVNckFiOGtmS1V2?=
 =?utf-8?B?YkVWWCtjdmtlL1BnSkc3MHJScW1vQWt4NEYybGI2dklJUEEydnBpWm9rck9C?=
 =?utf-8?B?anRtSUFKVjQrQ3hKUTMwMHBxOExLWjFnTEllVUxWNXVIWXhPS1hxV05KaVZD?=
 =?utf-8?B?ZUN3c3VRZ3EwdGJLLzJwMjQ2TSthNCtEczlmN2l4MzFIN1luVkRrYXZGTlhD?=
 =?utf-8?B?SjViZmNKUWVwbjIzYy9rWFpQZmpPa1hZYTJ3ZGRTRHAwNTg3ekg5S1A1REZQ?=
 =?utf-8?B?emQxQ1dOVXNtSjQwRU9XMEFzREl0djBEWHo2TVNGMjZaTmJZTGJqR01CVm9x?=
 =?utf-8?B?L2RPQzg4elBNc08vZlIxalF4SEsvcnE2citFZWhtZ3JLWEtmZ2lQZGV3RnFI?=
 =?utf-8?B?WHJxN1VVQ09UQVQxNWJ0clJHNENrbHpXM0d3YnF0L2pvUWlpdjZIQ1FjK1JK?=
 =?utf-8?B?TnN3dzdYUWhuQmkyL25lbFIwK3Z5SzJCVU4rYlZPUHI1NEZFN3U0TFNqUEVW?=
 =?utf-8?B?ekpFN2NFcURsZlNpczlqY1dNTGZjYTdlbmdjWjRHRHlkR3l2SUtzdEZvVGda?=
 =?utf-8?B?dUdCK2VPYVJLVGN6anM2aW9oVWpaYWRxQlp6bVdhTFJxaEo2aXJROU5oWTY0?=
 =?utf-8?B?V3ZyRU1Ta3d5VW1sYytBQjloekJYL0dwemJjQk56eG1Dem1JdGlVMjVtb0ZH?=
 =?utf-8?B?UWh3dTIrZXB5RkdtN0NjeDg5MTF0anZ3eDZ2ZEtRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?anJaRE55YWE5bjErR2NZQXdMcENGNlM1L2lKbkZQeTlGd1lEbFByT3RHSDB0?=
 =?utf-8?B?ZEpXR08rRjBTNkVJeTlYL1NUT1NlVG9nUmI0U2E4UnowKzdUdEVkTHRZWitu?=
 =?utf-8?B?Qk16cVhuRWRTdGxUa29Qc1hEZDhNZ3NTQjFGL0FwdzloemRvNHVnNFU5Y2ZO?=
 =?utf-8?B?WjNtUUdpSktNcndlU21kbUpnNEY0M05WT2pBb2hkNVpJT0d4WEUyTFFrazlm?=
 =?utf-8?B?OENBc2ZtMzhwZFgrenAvTkNSUmRSdENkVVVmdCtFb0V2bUt2TnZQSUU3cklY?=
 =?utf-8?B?NXI5T2QxQXBycDJLNUxCM002TThxQjluSTdIM0x1dUhZNFlpWnd1VkxJTHBW?=
 =?utf-8?B?TEwvOFB1VVU2TlpZbk5uN3UxemhlN0I3aG11alpVMVBPa3VrRnNiQnlSZHBM?=
 =?utf-8?B?akoxelF3S0trRmR5RjJOUGxKaDdPaVZFOWYyTkdFMWVrSXIzQUQ0dEp1eDZB?=
 =?utf-8?B?ZzlPNFBCVDV2azUzNnFLTVQyb2hyb0IvT3hvSGRxSVZIeUVlamxjUFRiM0x1?=
 =?utf-8?B?NERTRlhlSFV6YUNWR2xuQjVjRGJwWDh5dUJNbDhrb0JaWDdsc1lNbjRpQm1x?=
 =?utf-8?B?ZkJYM2s1MnVxQ3IyZ0pkUDloM254ZFhqeE9IdGx3cGZMdVpISVZIWCs3L2sy?=
 =?utf-8?B?WmpmNEhQTnhwTHBFbGdCMVdGbHRlZGU0WTN1TFAvd3FjeG5BaUFwYXR6MzJ1?=
 =?utf-8?B?RWdFc0lNcC9rcGx4OXdnRkRhZmhFM1IraTY1aVRDS3h5VGg5Tk9VdWZLTnhS?=
 =?utf-8?B?YzhPVnZTN1QzNlU4TnpMZEZ1UkptNVNmK2VjZ2ZLRmVMc2N5VjhzMGtaa0ZJ?=
 =?utf-8?B?T3l0Znl3aWtPbVlmcDVXUFkvU0tuQVRhdHNMcmowWFNDc2dhbFBObjhtQVdU?=
 =?utf-8?B?UzJoTU03UEcwS1owZ1l3SWJBZG9nSXVsUzFCelVwL0FBVlZqNjJjdjFFRVZi?=
 =?utf-8?B?RGYwTUxSWU4xclVKL1NkYTZQTk03T1hvY3kvVlkzTTlDaDNRbmZjVmZkL1N6?=
 =?utf-8?B?WFhhblVRY2VwUVBiMW0rbklERG02K3VBTTBidlFCTXpkM0tSZ0NLL0F6d0xM?=
 =?utf-8?B?Mm54MkprdSszOUphSDl2bndBS3hPM3lYRy9FRGxlWjlZTWlyaThvVFBnb2dN?=
 =?utf-8?B?ZDVxZlFCai8wYlo4MmdYNW50MjN2dS92aVFnRHFMTlZDWGVEdHZqczZaQWNl?=
 =?utf-8?B?YUdXcmRvMndCek9mUjhoOHZHeCtoYkEyWkIyYnB6cCtuakppeEUyRjR4N3VR?=
 =?utf-8?B?eEROL2ZwZkR4a0czZzdmTEJ3ZTdkcngvRnhJV3JmQXpjSzhXRFBHYmhPMk5Q?=
 =?utf-8?B?NEp0R21MSVBWZlJsWjdxS3IrRlJueDIrM05UZFhFb0NEejRxN0wwcFFRdy94?=
 =?utf-8?B?bDlwNEllYlhydENEYUNjREhYTXM0R2lLdFhVZ1hnK3p4R0VUSHZXVEFiNTE3?=
 =?utf-8?B?a2NlUmlIaVJZUFFvdXdtNVR0R2YxQjJFVFpjT1c4YVBMemxBNEZYb3A0SWVF?=
 =?utf-8?B?QU10aDlLSnVReDNDTWZRdllLODgrMjhHVTVzVkpzdy9pVzA3bkd1dG9LK3pF?=
 =?utf-8?B?YXd1aDZaSDY5V3ZHUEhTbjUrM3g1b0tiUWNvRGFlQlR0NnBpS3FBc3JCbUtM?=
 =?utf-8?B?SlFzUzFucEMrNUtlUEQydlhTcUdmRmNTMmV0OVFjVzJ6T2pIeVB3WGEvVGRF?=
 =?utf-8?B?THpLR2I3c0N2Z1Vaa0lPUER0MElSVjByN0NKenF1VTJKeXJxUm5MYklwVDVq?=
 =?utf-8?B?V05IUXhWbmViWmVsbWhoVVozOE1VczdDK0lESUZCZnhmWW8xNlZvUWRXQS9x?=
 =?utf-8?B?dnF5YzZXdVBLSkx2dnN3NG01cHN0UVY5d2Urbzg3VWlaWVhScGNQY09lVWhM?=
 =?utf-8?Q?zsPkd2cyDm+X3?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 51e44903-f16e-4869-b31e-08df550dd5c4
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:30:02.3316
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16153

On Tue, Dec 08, 2026 at 03:37:38AM -0500, Michael S. Tsirkin wrote:
> > ... but the batching mode
> > should not turn a dropped packet into a dead queue.
>
> Why not? It might make debugging easier.

Sure, but isn't XDP batching just an optimization?

 - non-batched path: drop the packet
 - XDP batched path: retry indefinitely

Why should the error handling semantics depend on whether sndbuf is
unlimited?

