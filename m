Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=61.247.196.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296776;
	b=TYHiEjLd72YHDc5PpBqPjPJTyyMvOj5Ek0vaGlE+K2aekWUnMRRoL6qB0+gjpJIndJtj
	 +qd6W2GImv5REY6Yoo/c+a43LpzZ+ZTGcyaY0kIeDfweBnaJ6nLsIb1CjGSumztchu7xx
	 c5OaHUzSOU+Cs9b06x7lh2TbvzalwX8u5MMSCaD2bZz7aOWMYnLtIzN6VAfZS6ovHyrJ+
	 c5ouo40uxwDo2pbXUTVPN/J+fKJzXOOEIJ65UE2gAQ0m3r2vjsFYZ1wid/sGhTy9fO0Ym
	 j1glVSbYeDrbEpkrIh+umqrUqOr+8lKTPlGEoKD6E+rpWz3MWCS+aNNqqsKEVX/2peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296776;
	h=DMARC-Filter:X-Originating-IP:X-Works-Smtp-Source:Received:
	 DKIM-Signature:X-Session-ID:MIME-Version:Message-ID:Date:From:
	 In-Reply-To:References:Importance:To:Cc:Subject:X-Originating-IP:
	 X-Works-Send-Opt:Content-Type:Content-Transfer-Encoding;
	bh=x1TK++zaxN9BDN+dCYvyp+BEvE2JICMf/ChaELdbxNI=;
	b=YcJ2MmyP776dGllTV1byWAyXMTeD8kdSHu49y78u408tSgEsdYph1Mh5TiOhXc6v0Mkl
	 jg3QmEozJZP5cxlqJovZPmJH4BWtaIRC2TyMmLwZS0EK0D2y9sD3Vpb5tXHte4x78AyPS
	 isKArdrONHstoKgz4UsLUoSjZotX50UN9gL+IYa4D+tEqt4Go6kJDQc3q6C7JfxOi1frn
	 5U9/mkFmllhtrdi33y9sFDBE5g8N9dGNIFacQ3SdVBEFvJHX61f3Is1PnZdE/kmDIYJJA
	 Hdb1m/gpoSqZ4Km4PQJPVLXWk9f+LqKNecftT8z9ZV4Bsb/TxwNzAUS2Jl9RvM7bMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=naver.com;
	spf=pass smtp.mailfrom=naver.com;
	dkim=pass header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=Vt6AhEEF;
	arc=none smtp.remote-ip=61.247.196.216
Received: from mvsmtppost04.nm.naver.com (mvsmtppost04.nm.naver.com [61.247.196.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4D0606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 11:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=naver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=Vt6AhEEF
X-Works-Smtp-Source: frYrKoMlFqJCpNmXFoKdWHF0
Received: from nv1s-hmac-real-37 ([10.180.31.91])
  by mvsmtppost04.nm.naver.com with ESMTP id jYoluXOSRvaWC8XTWLADpQ
  for <multiple recipients>;
  Thu, 03 Dec 2026 11:19:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208;
	t=1796296767; bh=x1TK++zaxN9BDN+dCYvyp+BEvE2JICMf/ChaELdbxNI=;
	h=Message-ID:Date:From:To:Subject:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Vt6AhEEF4X8p7LUba/teDcrQPVLXyQepkI99dqhyPT7t7f5aQSERucClqAHLVhRYy
	 5NgpVZ3GGNkgqBN3xLrOM9TJ/pW9fPyN5UBT7rQYNayMKabtEVPsL46Sp3p6UdXmQE
	 5+MfRWqYF07qOhpIIS8U0YqDehXWVBSsemdZ7skg0cHxX2uzw/vp3xstw6Uj/wldIE
	 S1hkxSJZLxUJtu4ibUtS18JDD7l557kdB7YdJdTYxYIxtkl+Xehxqd5VqWAOK6xq7h
	 Tohng+QVOrQvG1lhIbv/Kj4q52VFsoRKXC7Yc/flm+yItcyG9ZDfxGaaTUqBewatvx
	 e420Rh9MWmWaw==
X-Session-ID: 18d037229550f7a358775a82d83db3b0969f6abeadf0f7799b982693e471ddf9
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
Date: Thu, 03 Dec 2026 20:19:27 +0900
From: =?utf-8?B?U2VvbmdoeWVvbiBMaW0=?= <forfortuna@naver.com>
In-Reply-To: <20261203033538-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
	<20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
	<20261203033538-mutt-send-email-mst@kernel.org>
Importance: normal
To: =?utf-8?B?TWljaGFlbCBTLiBUc2lya2lu?= <mst@redhat.com>
Cc: =?utf-8?B?SGFyYWxkIE1vbW1lcg==?= <harald.mommer@oss.qualcomm.com>,
	=?utf-8?B?TWF0aWFzIEV6ZXF1aWVsIFZhcmEgTGFyc2Vu?= <mvaralar@redhat.com>,
	=?utf-8?B?TWFyYyBLbGVpbmUtQnVkZGU=?= <mkl@pengutronix.de>,
	=?utf-8?B?VmluY2VudCBNYWlsaG9s?= <mailhol@kernel.org>,
	=?utf-8?B?TWlraGFpbCBHb2x1YmV2LUNpdWNoZWE=?= <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	=?utf-8?B?RnJhbmNlc2NvIFZhbGxh?= <francesco@valla.it>,
	<virtualization@lists.linux.dev>,
	<linux-can@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>,
	=?utf-8?B?SmFzb24gV2FuZw==?= <jasowangio@gmail.com>,
	<stable@vger.kernel.org>
Subject: =?utf-8?B?UmU6IFtQQVRDSCB2MiAyLzJdIGNhbjogdmlydGlvOiBmaXggdmlydHF1ZXVlIHVzZSBiZQ==?=
	=?utf-8?B?Zm9yZSBEUklWRVJfT0s=?=
X-Works-Send-Opt: 0rR4b4e4jHwYM6l9+HiTKHmwKNmwFovXFxEqaA2ZjJkaBd9YKBmm
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDM6MzU6MzhBTSAtMDUwMCwgTWljaGFlbCBTLiBUc2ly
a2luIHdyb3RlOgo+ID4gKyAgIHZpcnRpb19kZXZpY2VfcmVhZHkodmRldik7Cj4gPiArCj4gPiAg
ICAgdmlydGlvX2Nhbl9wb3B1bGF0ZV9yeF92cSh2ZGV2KTsKPiA+Cj4gPiAgICAgZXJyID0gcmVn
aXN0ZXJfdmlydGlvX2Nhbl9kZXYoZGV2KTsKPgo+IEJ1dCB0aGlzIG1lYW5zIGRldmljZSBpcyBu
b3cgZW5hYmxlZCBvbiByZWdpc3RlciBmYWlsdXJlLgo+IFlvdSBoYXZlIHRvIHJlc2V0IGl0IG9u
IGZhaWx1cmUgdGhlbi4KClRoZSBmYWlsdXJlIHBhdGggYWxyZWFkeSBkb2VzIHRoYXQ6IHdoZW4g
cmVnaXN0ZXJfdmlydGlvX2Nhbl9kZXYoKQpmYWlscywgcHJvYmUgY2FsbHMgdmlydGlvX2Nhbl9k
ZWxfdnEoKSwgd2hpY2ggc3RhcnRzIHdpdGgKdmlydGlvX3Jlc2V0X2RldmljZSgpIGJlZm9yZSBk
ZWxldGluZyB0aGUgdmlydHF1ZXVlcy4gVGhlIHNhbWUgZ29lcyBmb3IKcmVzdG9yZSB3aGVuIHZp
cnRpb19jYW5fb3BlbigpIGZhaWxzLgoKSSBjYW4gYWRkIGEgbm90ZSBhYm91dCB0aGlzIHRvIHRo
ZSBjb21taXQgbWVzc2FnZSBpZiB5b3UnZCBsaWtlLgoKVGhhbmtzLApTZW9uZ2h5ZW9u
