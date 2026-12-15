Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331951;
	b=Wx+PZgo+TarE7YW3UXSFF0ERDSJHcIux9xd3NdihB+mpLEJZgvdRM04vib+W1JJy7cKB
	 7D0Uc2/LPVsZTmnIufXLSNv/Lor7b2ynpxuMWRGlQnqwIBUfE2lZ6Nxtgpv3Nxn+t4qeH
	 8KXgG4rMx088LmglUN8SQkP+UwiIx/Na3x6crRNWH+8NkrSzaqg99A48+plg6ENNABOiL
	 q4C6w9HhBsBgb10JjckJkxufDT6lh5B8vuHUa94ElX4uVt6AGc3Fn319MCpJDrLeJ3BeT
	 7pp37i+ZdyYumvEbNMBs0b5iixU01cCOLQx6umAly+k2P2YIjaOQafjRXHOJlG/53Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331951;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=khkht5GWnhmJUmKxpSfJFb9QBoJHhnlbZcXt5/TqP2g=;
	b=2EHFKRWltVMZdFSoYad47OkdabzxXD5lSUeKh37vahBYoFJjLlSb3tG9FKkWv5/q+cjh
	 X14mMacFHUEnAJ5icLUN9HMZd74GPX9mMoCMkmCbwQjtqkqgTFkNfnAj6t8ye/40/H4T2
	 sIb8guFAtFb8Jp94qgJonImqmmL75WuyaeaQg7d+60qCnXZIfTF9D7QucKAW6XVXP9SDt
	 KEzpOUX++CcWM/qQ47kznVVBJFzNznsFXrpLvLAWsRjq2UnBxIR6SyFTUKktV5c9Gc5pv
	 jy3bgTcYoGQEF7dq+yzQnyhZBxLRLY4GmBWWvJHPGDPvPq+H3z3TF3WSS9yh1QcMOag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MmfQkBXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.29
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011029.outbound.protection.outlook.com [52.103.66.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D01A606A32D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D01A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=MmfQkBXb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dV93XoR0AnNWZrElDnhkt8x6uV2Mbrhmdf7mFS2DeJJpxoJE2Z9GMaNgK5AFWzjmIs/DIL3Er1BA8K289LF/1u1aa/xNbqvy3wDyW2i0GM+D0wJqzqfE29+Bzvrh98TpWHYZ3zmbRC5FN0Br1g0SFfmbAgnNU2v6uXLVW/rS3pL/47+eLNIXrikdHte1lKEoLbNdtFcsFNFr2oQ9hCDg7670xdlqt4gSiPTuNNe4cklHiDC/sX0RIgu9brt5q2z0FERYmw8FtH0yKT8iZ5+bwdM4M+AXSQ17JiFZPnBi8sWfSMV5+XSbcIfeZu23RdUNjeFRrXbRYGKFdcAVZAMLXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=khkht5GWnhmJUmKxpSfJFb9QBoJHhnlbZcXt5/TqP2g=;
 b=MpaZ953X/AfZ5InoItfbdaVomIXTkobN+YbS7ib0dBNo0FR66D3Kt75HDUqN6QzbSgtII51ZAFPpToWR4B0zNc3gTZr13jNh+QGaZzKObCUfnIvpwahIvxw5UzgPgw0dLnU+BmcgUkiKJH6BenQ+N2glRnTY7o4X3c+gavODWhcvKNjfAqzMQhZtt/mGsMDZGSrBt2QGzkbswB+HfhWjEGxcK2jBFPNE8djtLCDGDQacKm1TeR+osXkKWE/tO24r7PQlSshaP5Xvyx3uXLZonyNQg6dY8BcwO2c6VZtR3tZf2M6dLaBfN3mQ9yJiZly30FMSZBcPrWTwwSFaX+vIdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=khkht5GWnhmJUmKxpSfJFb9QBoJHhnlbZcXt5/TqP2g=;
 b=MmfQkBXbIV0Xn/Xj69KvZr1zWIglH82XXSc0OX/BQFAacBEyQ/HiW34+D3W/Bq64/IdiFHoPzVUmQJtZ2AavUClMnvENox2AwqIo8RJmFo9CZrXStgYE5Kr0HJNhASwriy1lzW5C/L+E9+QulUaXFaJXKCTRki2ClGt1GfaScW5w1AglxCmnMjQsZ5HMiBNi0f9XfbhShc4eYsrMUyRrbsYOagd5WlXdZrD7BCvcI0c0dbr2awnfhQM1RmvfQC20b5RA0FtKxQ34Gk2wtqCZCqY82Sls3JXigJaxO0b0uFlj1UbHIy10Z3JG9PLJ3oQDnMFqUNPlI3YttY3x3nQ11A==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY7PR01MB15723.jpnprd01.prod.outlook.com (2603:1096:405:290::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 10:52:25 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:52:25 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_v3]_virtio=5Fconsole:_treat_the_ports_a?=
	=?us-ascii?Q?s_unplugged_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB10251AA2AA6FCE3C619072A9AE75F2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>, 
	"Jia Jia" <physicalmtea@gmail.com>, 
	"Stjepan Poljak" <stjepan.poljak@gmail.com>, "Amit Shah" <amit@kernel.org>, 
	<virtualization@lists.linux.dev>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261215022235-mutt-send-email-mst@kernel.org>
Date: Tue, 15 Dec 2026 10:52:16 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0042.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::20) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <d2e013c9-8bc3-40fd-a214-e2fafc2a3b70@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY7PR01MB15723:EE_
X-MS-Office365-Filtering-Correlation-Id: c4d0d4d2-a898-47a7-c000-08df5a9980db
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|19110799012|8060799015|15080799012|4140399003|25010399006|51005399006|55001999006|5072599009|6090799003|23021999003|24121999003|25031999004|22091999003|1602099012|10035399007|40105399003|4302099013|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Z1lWNG5HeXJ5bjVMUkRrZUFGQ2Z5M3NwTEc2MXRuSkE1K3NFK3dmRXhrdHUx?=
 =?utf-8?B?bUJabkhtNWwrcUV6N1puNXJoWThKNUFMU2JDMDIwNWE3RE9jdU9Ra3NjVUJi?=
 =?utf-8?B?YkxhWk5DSGJUUGtmNU1jdFB4ZkxDSHBUZWU4b005MWRISktCb3p0UVh0Vkll?=
 =?utf-8?B?UkY0OWtsOGRZYzhNUDVaejZmQjd1MzhjdE9sL1hkZGxEMkUrK1MydnY1MFV6?=
 =?utf-8?B?NHV2eFNPY0IwUFBCMWtTaTFSNUE5cjVhd1FUZkNmQjI4dDErckV4VnNyVHNT?=
 =?utf-8?B?dGh0SFVDWDNEamJkZHE2dU9QZmVOSjMxZ3FMVkR1aDg0dkt5bHg4cXBvdXpX?=
 =?utf-8?B?bTdTNVNNaW1MaUpvbDF0SS9pbFE1V3dQZUtCVG5XU2FUWUVPTDRocGg3OXhJ?=
 =?utf-8?B?SWp0UTZTZ1dUT1o0QjBycHdReDFLYW5QRGRNYjI3MmJ3NnVIMmYrOFpqVmI3?=
 =?utf-8?B?M1doMTlyTFNqUUxTNitHTEZwVVJXZHdGaW9oejcwdndrZDR5MHZrblByQW11?=
 =?utf-8?B?dDVETTRMeHYvTnBHK0ZKSVRDWlpDdEFoUDZCelpTSFpyRmg0MnFTaFlmMzBp?=
 =?utf-8?B?WTlDR08wWGh5N0xjLzUycHF0QkYyWWVmQzU3dWVBOGd3L3FjajhsMk9XK0Fk?=
 =?utf-8?B?ODhVMmZidE9vV1RwODkxSHgyemNRMVRLZWpCSDI1UW1XaWU5dUtaNDNiVkQ2?=
 =?utf-8?B?ZDNVZGJyOEEwM3cwTVl4OHQ0MWJWV2RQM1NXMWU3MTFjWG8wS09ITWNnZ2ZQ?=
 =?utf-8?B?Zm52R1JGSmZ6cVBGZk40bjdJamdnVVZjejVlQTZWUkdtYld5MjVMaHRqQ0FV?=
 =?utf-8?B?bE8zangxQnpjMlVLUkJqMGtNUm9mWTdaMC9reEQ3bFp4Zjh5UUNLVnVPdTE4?=
 =?utf-8?B?SmcvQmk3SW5aUWZJTTNzNjZxaFVGNmVDNFVkQm9uR2syRFJFd0FoR0N5VGI5?=
 =?utf-8?B?M2pmVENKR3F4Qmtadkc3RVlCOFNuNG9HQVp1VFdSRjlCTjNjRmwySTdsYVFi?=
 =?utf-8?B?YnJTZVhxQXZaRjZLMTN5R2wwZ3lHTzh4MlBNNTkrK1RyZnYvdGpJVHE5N0h0?=
 =?utf-8?B?NEQzVXliT0kxa3BrbDI2bzk0V1h2NmRETXJOb2xwUytxY3RVRW1BdldTa0lx?=
 =?utf-8?B?R25zVnkzaE9rclBCamZoMmhDVE9jMjIrTnV0QXNOVWlOazJwd1BQMnpaQWVO?=
 =?utf-8?B?a2pZUzliOFZCTkozK0pqMkZnbzBPckVmMXByeURtZ3Mwb0hIYUQ3RUlYN010?=
 =?utf-8?B?cVJ0Y2IrUFdKS1E3bG5EaGhYZDhQMW1BNkFYeTVFdHdtN0VtTXdDREowOWo4?=
 =?utf-8?B?VXduL3NJc2diNlVDTVNWSDQ2RHRNa0g1WHFYUFlVQVJ3TEJYdVFYTW14Wmtv?=
 =?utf-8?B?TnAwRXJ3QlhzbjRUL0IvT2pobDZPc2YrVGpncXd1VW5mZG03M1NnS1U0MFBh?=
 =?utf-8?B?Q3lFZ1p0ejFCNnhJNzhHWkRBRVAyd21pRTlCaXpVMVorWUR1K0cvRHpBOG5V?=
 =?utf-8?B?VTFQOUMrVWlZLzdOTDVXeTJHN282R3FEMTJSVkluQXdvQTZoWDA0ZDJQTTZC?=
 =?utf-8?B?eDl6UT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGJEUzdyd2NUU2dhZVFwdG5WUTcvL2l2dHJXVE5kZ0o0MHlqN0ZISUNCZ3Y5?=
 =?utf-8?B?QnhSbVpLSHErN0ZpZlJXaGxjRjd3amxCc3VCMkFxMWlNN29EY2hNMGN5K2hp?=
 =?utf-8?B?cW1hTSt1NStyMktBNDAzRURqQXYxeXJPNUNoeWcrVCtEK1QxSFFUUld2UmtV?=
 =?utf-8?B?QlI2cTB0TVRlWk9YRkJlRURrYS9NV3k0bllEQlVJRjZaUitnTE5NL1Iwd2x1?=
 =?utf-8?B?T0J1dWdUS3BPemVnU0FYUENmZ0lIVW9MbHVlQmU1TTBmR1NHbW04a2xaNlpO?=
 =?utf-8?B?b1JuNnJFWmpkRzdsZk5aMTV2NDFVZTdPM0pUajJBQVdkUE1PUFl3T215Yzl1?=
 =?utf-8?B?WkRkQnRaSnpwUTVRcVlpd3pTa3pvb3B0bFNsSVNTRitYRTFRRk1QdmZDUmFV?=
 =?utf-8?B?N0tvUlUxWE9ESndmZnd1aHRGbzgvMkwyUDRiVXJybkhGdy9iWEp0SXEyNWJi?=
 =?utf-8?B?eHNialBLQzNSYk1BNVMrNnlwK3IzaWVnVnpvTDBMN0lTanY5Um91RlBVb0Za?=
 =?utf-8?B?cFlWNVZaY0VLU28zVmtpa29pOGs3THhaS2hYbVVab2kxdnJmSFBIeVkrNEw2?=
 =?utf-8?B?d0s5djlDT2VWYlY5NW96M3BIOHJzQVZUNHdIRHA4OE92ZHNhT0NUd2ZRQ29k?=
 =?utf-8?B?WkZTMDFMdU1Oa1UvRXpEbkFvK2p4UG50OW9Oc0t3V0tyeWJtVm5WNEtzajNF?=
 =?utf-8?B?QTJ6V2Q4N2xHN0dES0lUbWluUzk1TllBVGtwN296cUtCZzBjRjFWOTc2ek9z?=
 =?utf-8?B?YkM3R3Y1aWhnWmhHTUlSZ21abXZSTm42aG5kMDZKSURsTENEYlNMZXJjY2Qr?=
 =?utf-8?B?YlBhTksxWHY3ZTYyYXFWTFd5U1ZiekNhZFpPK2hCYk5qNDVvZXp6ajhYejJL?=
 =?utf-8?B?Ynd3eGZWSWFQMFV6Q2trUDVXdjNVVkd5M09KM2VRcmM0SDJ3cEhQSnlSbXp2?=
 =?utf-8?B?TGVPb1VyRXp1K2xXc0w0THdiWEhoL3ZhdXVTckwzdzVoRjl4Y2tkbUxzUXZB?=
 =?utf-8?B?UnlrQlhrZlJ6YXcyTXU5NEJDbExGNEZjOXArcHJLTFYxdUEwVHBGYXBQcjN4?=
 =?utf-8?B?U3ZEMEtrbGtMRjl6Umt4K01hdmYzUWMxUTlPUjMzRml1d1p3dWdPbmJub1l5?=
 =?utf-8?B?TnE1RncrMmJkSjNqaisvdUprRmJnM2M4M2NISDBQU21MdVdaSkJKMldjYVFl?=
 =?utf-8?B?OFU0bXBtWFhoc0Npdm5SSTdNdGZJTGRPLzhmS293dTVJaVdWRWhja2F2dnlE?=
 =?utf-8?B?N2FKNHpLT1hDODI5bjNPRXprT0hwQjhWajh5VmVaRUpCSGZGQ3MrWWQ1V0hC?=
 =?utf-8?B?M1hhV01uQWNRZENWYWp1VVk1QVdiV0lORXZBVTA3WnJkTmk0WG0vTEZHRGhZ?=
 =?utf-8?B?V2F0RGZmdEtJMW9YeWRyZjNDMEQ1anZBSkc1SnNzZFVsM0FZLzJBR2NkTFZV?=
 =?utf-8?B?N2hPekRaZXk4UmJkZnNwcnlOb0RSRlVUNFdWbzAzSW5ZQWNqS1RCZ21MMXEv?=
 =?utf-8?B?ZFRDVGRyQktLcVZVUUpYQ1lyTy92amNsWlNWYUV4RzROcGtpNWFxR2Eyamd4?=
 =?utf-8?B?eXlwQXlsV3hQb2hkWFNVK3F0Zk1TRmgvS0VVSmNhU050Vnd0aDd3aEJDV3o0?=
 =?utf-8?B?dkl0M01zUlRpcWZjN2Fob1BmaDlxTytPS3h0N2VidURES2FiNk5vdHExcFpS?=
 =?utf-8?B?K21OVnlOV1dKeDNFRVpJdTU2WmQzbyt5dC9LVkxoUTMwNUtzQ3Z6cTFjRitD?=
 =?utf-8?B?c3ZxYi9NbXg4Q3d3UXQvSi9VY2JUMExJVEhjcVFjTmRYR053LzNLNEpzczYw?=
 =?utf-8?B?bmZJdEw1VlRFUUZhQWJOVXc1dU92YWU2am5zNHliYzA5NEoyZmhtV1gyY2FQ?=
 =?utf-8?Q?iZEA7XJ5uiB+k?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c4d0d4d2-a898-47a7-c000-08df5a9980db
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:52:25.2292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB15723

Here's how I see it.

Stjepan's one isn't about suspend: unbind with a port fd still open,
then splice(). Both Jia Jia's v2 and this patch fix it.

The rest is the failed restore case.

Jia Jia clears the vq pointers and uses pm_freezing to skip the second
teardown. This one marks the ports unplugged.

Basically they disagree on what state the driver is in after restore
fails. Nobody ever defined it, so each fix makes up its own.

I sent an RFC on that:
https://lore.kernel.org/all/OS3PR01MB10251C014940337C397CE8A51E75F2@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/

