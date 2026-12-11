Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997624;
	b=thinvEU2VAv/ZYYWLcZS8FeBcZ/svg9UvtyMP6FOp3uRZ6nvdalPS8gVuEQdl0QYAACQ
	 hS2Td9IOPKHDLiF+s4/gzTzwBwXemLcWNZIe1yCsCvrLrzH/Y8Emx3f18m8hYR5sDs7T2
	 OB+HMq0iMUVPOJkGwQqrmmnKw2lC8/SwSzeG0WaytwVzNWJZlJg7YGjXPXeFkP6ROG27n
	 RVO+9LmUWgOcJT0q+kPAvVq6eY2H4LxSCwGHx9hiv1ixvKea7yhvFqdZ/W1PTzHOXnirq
	 9jr/OrpYthyCCutMeNfPmbNBO1WrQ2RS47Xmtk1/GNpEuicVMZ1F/91/UEF5Za7vHtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997624;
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
	bh=tczgVpZnlYZxApj2S+rFmIKtgL6/zhp70CdZTOzoUHE=;
	b=5XtxMVhlwVaVS5MgZXiV8wI2UVvpxIhal9+PvB0agX4ZGk2IzvZM9GvT2IINYAvvEK89
	 7ydRSghck2b6z3zw343hu/qbD/hC6cYECVt0O2j3GQULpn+DFDK2KCQ3L/iFTGF8KLnmU
	 7e4o+Y9PSl1WZjd1BIomKlKWRoLk5pPhs0llc+PDUpb1exjTMvbJC+gn1Hm8q+T/OrYqz
	 wjaWMpdTKS1cZCQjIb7xkbZQrJLbF3N5oqUSBzqjCiNJH7+eCeHdsD43XBhseIQAPyr3g
	 Tm3CzG3AlVnVAKZnjCnJi3urCWUt5GXwfjhQ78I2z9mH2Iz9LB0J0MbZQB5f2UQjeBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TYcb60I3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.19
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010019.outbound.protection.outlook.com [52.103.66.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAB7606A330
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 14:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAB7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TYcb60I3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t8oPvluBJJoT89rtzGHkhsOWq/HUDQsQ+yd1WkqhCU/UBN3Ox4Irw336YGZoJehZpvBwbduDthzg0WBAQRPCB42LwXduflRw5OF9hfiWVwXN/MlNtpuITZj60Wocgj3gPXNWD/bmlv/IvMlF6rW3RO7/L/ou+aHs6tzEcrCmooHjo2aYtMKGP0ENZIb2hvMMF0oHYXY92b8FNn16g9t8l5veKpo94JeXSwgMEGf02xJtocRzyYJe6ByTIe89QXon6RJXEQarHAEiJ1fdU4ud9NWxHIffEULhIZPDnCM49WggWczIasdAiPu/9hQGMQcLqhBS+MP/qmpXjLqGM7NS1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tczgVpZnlYZxApj2S+rFmIKtgL6/zhp70CdZTOzoUHE=;
 b=aYc3kWKZyCHnHIE7l65OtvM9HOTh/ncU/q3f4idALhuaJGvOu8K4LC+QIuqumtpJk1UTquWR/LrhagsgI9Y5d/rVPqcNjOL4kLwLmii3xFArW53O8x1PsIW5vewzFI6f7vx/qzwyTHBKUO3VTm5huRuX0AwxxHF7ibVbf6S2cP/EZaqehtP1ZWi1f4sd6xswOAOpvSJHUnAwUrJnZZISbteMtN3dNhJ0HNY1iREzTzGEZsAPssBkgcroqVFE47hXC1kcTdQrmX+ytlpUlvf8tUAkYjbN0eJN9wb/WdjFBDZrcnpWVoPGo5NOfp9fo5NmQwMR+NXPA6ALz3undHdBsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tczgVpZnlYZxApj2S+rFmIKtgL6/zhp70CdZTOzoUHE=;
 b=TYcb60I3VwGA3uXLcRKjDbsaXACpIxgv4G8HRWZytAkL4SdOKQ+96C39DHV2ZbG9svlGPbBu6gHtbJ1tjWXfmAqWDeHkeARZTJbss4+KyU/twylcrbun0BS1Q4pMLNPttVTKvLp56PwCq0LDoB6hJ5VjV4AGBqGEXJLT6ePAmVNp2Xb2l+r9p+0pY6vX7yqii1miFyVeCGGQc8y8sXC6yUdgff3gYF9kGpDoUg8s/MeHUVUTWQOEBa4FwdFt2zuFkacqsgBkY4wZrHD6xU9Vm4rA4vZEqaGYBSLBdR3vtMK1IZELm7PxHASXcckJX4p5kbfko+yAdm0nnmotRKYbsg==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TYCPR01MB7026.jpnprd01.prod.outlook.com (2603:1096:400:bd::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:00:18 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:00:18 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH]_virtio=5Fconsole:_don't_leave_dangling?=
	=?us-ascii?Q?_virtqueues_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB102517434B688EF535CD88021E7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <zhaimingbing@cmss.chinamobile.com>
Cc: <amit@kernel.org>, <mst@redhat.com>, 
	<arnd@arndb.de>, <gregkh@linuxfoundation.org>, 
	<rusty@rustcorp.com.au>, <virtualization@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
Date: Fri, 11 Dec 2026 14:00:08 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0057.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::16) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <79cf04c3-da97-4f1b-a3da-214bb503a349@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TYCPR01MB7026:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a451a1f-ad44-4c0a-5b96-08df578f16c5
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|24021099003|25010399006|41001999006|23021999003|24121999003|22091999003|25031999004|19110799012|51005399006|6090799003|5072599009|8060799015|15080799012|12091999003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WTFKbHlKYkFsa245V0x0MVpUTXIxY01kNlJrQncyQk9RcXdWdnBKbWZuSExL?=
 =?utf-8?B?UTJjdTZFVzVGeTZZWVBBcUxhR1ZIT2I1UndJTkhLTGdCK1hXOFIrN3V0eHc5?=
 =?utf-8?B?eHRMQUQ2bkNRbUpKWkNaY0ZERDRsYmthMTdVZm5ueEZWcGdrZGZkK3R3TjJK?=
 =?utf-8?B?c3RjNElhNFZ0Mm5pb2ZPNFg2b2FyYnNsQlo4QU1hcURxWFBzRDBKYjVvaTZB?=
 =?utf-8?B?WTBsMTU1eFh0UzFKZWhld1daQ25wVFJ5Q0tjanlLUjYxYm9jZ2JjbUZxWXRn?=
 =?utf-8?B?OHRSOGR1Rmw0bks0V3BQNHBiYXIxbWlaZkZOSFhwTkpQU0VzcExhaHFtMzhW?=
 =?utf-8?B?MGs0YVpNODVxTWhKaVNuY0xIL2xoTTVJOTVyZ1UrNGd2NzJDc3NDY284NE1j?=
 =?utf-8?B?YjlKb09qbnFDQ0R1bXQ3NXk1d1Rxa1U4czYxZ1ZjemlBR1p6NkZqbjc2eit0?=
 =?utf-8?B?SHd6SFRBd01zQ0hiSFBTbWp1MUJ6bGtYdnhXT29lM0VIZk15UDg2Y3RkQlZ1?=
 =?utf-8?B?cFpWRlB3OTcrYURyWWVHSmlCbm5VYTFyV1R4dEI3R3Z2eDJEUzBwbEJXYUlS?=
 =?utf-8?B?TlFXNis3dWMxSWVNVjhLOXBWQ1dyc2hIeWJuVmY5MDhjZEFncXZoNzJKU01p?=
 =?utf-8?B?ajdvZ2VFZ1lEb0FkT2U2ZXRsd0VMWXROdlZURzNWbWxPTWE5bkJVeXBXbmxQ?=
 =?utf-8?B?WkRZSVBPeE5oblYwazQ0QU9vSEZkanpHcUR1VXUwaVFzZG1GK0dOYjE2aEV6?=
 =?utf-8?B?bGVrWHJOSmtQK3JFTjlqY1JpcGZueEt2Tm1UamQvejlUSXR0WHlsd29MaHVR?=
 =?utf-8?B?eVhTRXhaeDJtdUcvWnVhamxZTUJaN1hQczdXajFNdVhXbjZkN25BbHBiYlFE?=
 =?utf-8?B?SzBNWjA3SHJ3bUVxTnlJcFhHOWdkZHhnUU8yMTIrMGl3RDdGbDRpeVFyZmRq?=
 =?utf-8?B?RGxrNWtITFdaTmM1aGZoMkZHcGVOQTFacHhsZXFhM2pnRWdoVmFwN012MlpB?=
 =?utf-8?B?Nm9lck5WT2d6V2dOS0hRS2lNcGs0SE51VGdzYjlzWkcyaTJkV1dRVVd6SVdK?=
 =?utf-8?B?aG1XWldIbEhFK2k2SXU3S3hYS1hndGdxNEk1M0Q3cWJMdjNYOC9RUUVPZW9R?=
 =?utf-8?B?T0hZNzJ0ZUZWb0xqOElRNGJpVnFLZUdrRTNIVUdIOGE4QjlVNXp3b25RUHF3?=
 =?utf-8?B?VGRTeUYvS0R5OENvNlc4SlZOWTNaazh3U21QcElyb3B2ZFY5RjM1S0pyclo1?=
 =?utf-8?B?R2trRE5tM1IvUEovdFpQWmNUNi9DbWxlY242UDl6SWZhNjhTVjZLbVZIMmRm?=
 =?utf-8?B?cVg5MWt2bUdGK1E0dHl1SnVPemppTWRyQWR4YmRCS29NWXhvb1NGT25KUmdk?=
 =?utf-8?B?ZHkwNHVqWjJqbnNXbGlpbkxvdDZtMnRXdmw2SlZwT1NlVGdjOWpqRXphZXhQ?=
 =?utf-8?B?SGpYS2t1bHhHWlVhSGNMbXpreEtUcjFVMlQwWjFHT1FHZEQ4WWRYU3B1eFlZ?=
 =?utf-8?B?KytMNElWS3VsamM2bFI5cTRPeXpTWmlRaktPTGNEa1MrSXhCb3AwMlliclhM?=
 =?utf-8?Q?oC0QzhjFdTGBAFqEZEZixD4Y0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2UxdnBKMDRXZVlsNzQrSktDSE1mdmhEaTJKbmtRRTlNK1laenl0MjEwdWdv?=
 =?utf-8?B?S0hhL3NUU2l5eHUvd1lUWEM2ekRXMUd4NUZMWEY0S1pHeEV1Mk1iZGpjWEVS?=
 =?utf-8?B?UnRCS0ZMRjdCTjVqaDJkUUhqcmRuRzVpTzVtYkhBb1Q4eUZtZmJzT01iQUdH?=
 =?utf-8?B?bzdSd3UwalYvN3R4eXZINGM1aTdVa0VBaU84UWpZSHFYcHVBVmJTM3lwdHFJ?=
 =?utf-8?B?MS93dWFBdGVtNGdoTzFXWVBuMVNOQzlrR2N3T3JGL3RBOTlnb3cyUmJ0d3BM?=
 =?utf-8?B?ejlIN0FYbGhVcU9HNkVzek1HRWp4cUhMZmphVGI1bjc3ckNha252N1Y1K0ps?=
 =?utf-8?B?ZVBBb0w2SWtnbzViSWg1ZUl1dXgzaGo0RlRlMXVZWXpTcTRXME5TMUNiTmtL?=
 =?utf-8?B?QW1WNm5IMC9ubjhOU2QvOXVxUU5nWjYzYmppcmRBL1lqTW13elp3akxwL0tU?=
 =?utf-8?B?OUNFNHlwL2VvNXVUT3h3YTJOUlVLa2ZFcU1HWXYwS3c3Y09uYnpqR3E4OFdV?=
 =?utf-8?B?aUZvQ0o2eHI2NkIxZGFYYXpPWFhiWmtGdERGL1hvQ245cjB5a2FOM3hhK0xR?=
 =?utf-8?B?Z3plV1VWL1liVjI0UkVVdVk4bzN6ME4wZVo0bmlGSGFod0E0VEFhNk9CSUhE?=
 =?utf-8?B?cGxuZHJXRlo0cUFnQUtCZ1JZWElvaWI5SC9MWnpGTU5pWGxHQlI5aEhncmNo?=
 =?utf-8?B?dmdSSWJyc3hKMCtEZ1ArUENOdnE4VVI0QXhNbHBRL1FNMlVicUs5cE9WZktV?=
 =?utf-8?B?LytmbHR5a3RaVUNIbkxEZ2FxdllEZml6Y0lWbnFjQVdoM3l0M3BsRXE2aDMw?=
 =?utf-8?B?akUrSEJQSUhESUFiSDBOd28wSzRzQmZMNFBaaS9rd1NuWWM0eWJpNFRzMlFy?=
 =?utf-8?B?a25CQXo4Nlc3aDhYc0NIVC8yYlRudEtHcFFvTHpQQVRBL2dUWTBsWGl1S1Ju?=
 =?utf-8?B?bk0vY1VFVzhWWmdBSENWRWUySHQ0VDR4czRwRC9GZ2h0eC8rb1VOdzZUY2Qr?=
 =?utf-8?B?NEZESWVyeGlKWEJNMXZOMng4OGZ3aFMvRjdTVm9XN2NQL3E4dlFiK21SK2h4?=
 =?utf-8?B?aXIzUnp6ekVhZEVEYXJVWGl4dXFkVnF2TC9ablAyWjQweTc1eWFPdUNrZTFQ?=
 =?utf-8?B?UGV5UitXQWRDVXFTWmh5UWJGbUE4MDdpTDRaU3dLTkkxcWdqTDVySzBBdlc2?=
 =?utf-8?B?a2M0Yi9qQm9MMmV3N1VQZncwWDRERUVDb2htRG5DQmlrbzBjc2EvODVBN2Rx?=
 =?utf-8?B?alQ4dW5qUFNKTUh4M1ZJaGFTaWhlUG1lbVlYcGZkQjVPOXdSRjFnbTlsdTc5?=
 =?utf-8?B?dlJVaDJjcFlXV2lVcUVOT3lXaTdqMWsvM0ExK0w5VjNtNXp0QVliYWxvaVht?=
 =?utf-8?B?UTRlRE52TGh2VnJvYVArczFySUQvaExMZVVZQ3oyVFZkbk9YdFlrSDZXa2ZT?=
 =?utf-8?B?LzBhTVBkcE14Q0pTQUVYM3gzMW9ndGhyZ0VEVXg5OGh0V0JzRTJMOThKdnVW?=
 =?utf-8?B?TloxZzgvcVB5SkdHOXF3R2pVV2s0b1J4cytPb0ZhODRySEJNSkI0R08rdTlj?=
 =?utf-8?B?WURRc3VRZC9VVm1QQTdtUmVOMmszWHVrbHVWeVBpRWRORllQSS93OTlpVDJU?=
 =?utf-8?B?VVJFRTF1Y1g5R0xSUHEwa1JHdFJrRGdHMzZxNG4rY2dPL29OVGd6SXFKbWNq?=
 =?utf-8?B?RndVK0Z5ajZhdUNpWGRYdEZXTGpxQVZNVytCbkhvOXBYYzFKL3Y5NTdtdnp6?=
 =?utf-8?B?aFZpaGZQeWl4cXdtaDh6cGMvaWF4SDF2NFVrVkpoWSsxYm5USGREZHRTRTgr?=
 =?utf-8?B?YThER3FIQW5xNkZIVlJ5QXRPbmRIWXhLKzYyUjhlcHRveWlHeHk3a0RlWTZx?=
 =?utf-8?Q?NwozBw7e2yGiW?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a451a1f-ad44-4c0a-5b96-08df578f16c5
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:00:18.5725
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7026

> virtcons_freeze() tears down the virtqueues with remove_vqs(), but the
> ports and the portdev keep their queue pointers.  When
> virtcons_restore() then fails in init_vqs(), the driver stays bound and
> the pointers keep referencing the freed queues: closing a port sends a
> control message through portdev->c_ovq, unbinding the device drains the
> queues again through get_inbuf() and reclaim_consumed_buffers(), and
> remove_vqs() itself is called a second time, freeing portdev->in_vqs and
> portdev->out_vqs again.
>
> Clear the queue pointers along with the teardown, make remove_vqs() a
> no-op once the queues are gone, and let the buffer paths return empty
> instead of touching a freed queue.
>
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to=
 support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

We already use pm_freezing to protect TX from virtqueue teardown.

It also stays true if restore fails.

maybe we can extend it to cover RX and other I/O paths, rather than adding =
one-off NULL checks all over the path?

> ---
>  drivers/char/virtio_console.c | 32 +++++++++++++++++++++++++++-----
>  1 file changed, 27 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.=
c
> index b1b1aaf43e07e..4c3aba0b82b3b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -478,6 +478,8 @@ static struct port_buffer *get_inbuf(struct port *por=
t)
>  	if (port->inbuf)
>  		return port->inbuf;
>=20
> +	if (!port->in_vq)
> +		return NULL;
>  	buf =3D virtqueue_get_buf(port->in_vq, &len);
>  	if (buf) {
>  		buf->len =3D min_t(size_t, len, buf->size);
> @@ -559,6 +561,9 @@ static ssize_t __send_control_msg(struct ports_device=
 *portdev, u32 port_id,
>  	if (!use_multiport(portdev))
>  		return 0;
>=20
> +	if (!portdev->c_ovq)
> +		return 0;
> +
>  	vq =3D portdev->c_ovq;
>=20
>  	spin_lock(&portdev->c_ovq_lock);
> @@ -600,6 +605,8 @@ static void reclaim_consumed_buffers(struct port *por=
t)
>  		/* Device has been unplugged.  vqs are already gone. */
>  		return;
>  	}
> +	if (!port->out_vq)
> +		return;
>  	while ((buf =3D virtqueue_get_buf(port->out_vq, &len))) {
>  		free_buf(buf, false);
>  		port->outvq_full =3D false;
> @@ -1193,7 +1200,8 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size=
_t count)
>  		return -EPIPE;
>=20
>  	/* If we don't have an input queue yet, we can't get input. */
> -	BUG_ON(!port->in_vq);
> +	if (!port->in_vq)
> +		return -EPIPE;
>=20
>  	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
>  }
> @@ -1955,6 +1963,9 @@ static void remove_vqs(struct ports_device *portdev=
)
>  	struct virtqueue *vq;
>  	bool multiport =3D use_multiport(portdev);
>=20
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1980,6 +1991,8 @@ static void remove_vqs(struct ports_device *portdev=
)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs =3D NULL;
> +	portdev->out_vqs =3D NULL;
>  }
>=20
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2203,7 +2216,7 @@ static int virtcons_freeze(struct virtio_device *vd=
ev)
>=20
>  	virtio_reset_device(vdev);
>=20
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  	cancel_work_sync(&portdev->control_work);
>  	cancel_work_sync(&portdev->config_work);
> @@ -2211,12 +2224,14 @@ static int virtcons_freeze(struct virtio_device *=
vdev)
>  	 * Once more: if control_work_handler() was running, it would
>  	 * enable the cb as the last step.
>  	 */
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>=20
>  	list_for_each_entry(port, &portdev->ports, list) {
> -		virtqueue_disable_cb(port->in_vq);
> -		virtqueue_disable_cb(port->out_vq);
> +		if (port->in_vq) {
> +			virtqueue_disable_cb(port->in_vq);
> +			virtqueue_disable_cb(port->out_vq);
> +		}
>  		/*
>  		 * We'll ask the host later if the new invocation has
>  		 * the port opened or closed.
> @@ -2226,6 +2241,13 @@ static int virtcons_freeze(struct virtio_device *v=
dev)
>  	}
>  	remove_vqs(portdev);
>=20
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		port->in_vq =3D NULL;
> +		port->out_vq =3D NULL;
> +	}
> +	portdev->c_ivq =3D NULL;
> +	portdev->c_ovq =3D NULL;
> +
>  	return 0;
>  }
>=20
> --
> 2.43.0
>
>
>
>
