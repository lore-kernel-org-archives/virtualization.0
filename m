Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522108;
	b=KY/+3UC11UuNmg9Q2HlRDlSQLHgj0TqfvO8X0qEDDLA0Wuvo6WEQrTxRLEQCHmDu1HAq
	 m5qaLzMNM9E74chK178bTowwerFSNDtD6xFB+GYYLONX5qalN/wwcn3wEFR0LCxfsXG41
	 F4WuFOOgY7a+p1n8PYre9lDLkdS/aMR2heO98YbKr7q0yZiF7RuXdKE4I0ZCd9V10yaTN
	 IN1E2WBLGicaiJ751RnogIvx4pf+VzsLJwWQrbEFpXBh3xnhKoTCyCwiB138FAS1rMbE0
	 kBaqSBCRYsDBDJuIr9P+EpciEdhGwE+6nbdVE5FbIM4iIPBgADaKngQRER+Mqbw585A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522108;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 X-SRS-Rewrite;
	bh=QIVvcYh4hBDcH49uInLQ31nfDWdIztP6YiKbwbdE2Sc=;
	b=v6+ejuAWLdAnEYQ/3h0aiZNdxAO/xKOgJBfn+c8ivTs2h3dyY+72W5gJs0DQBi5Hdgmp
	 ngmgPYlwmE/nvMy7dcUOc3BdZY5hAAlOjeKJPsOP8nh6q61KgbxNj8q+pwG+5Yphv3Et5
	 VZTWJBs43iiYSOagK6G4DgMpZ6XJsqwBfSaebFeZrqnfxbJh+uAaNSPT2R7el7QYdus7O
	 a4Q4I73Bse/Z41r8yRwvxpPTq6P64nRVgty8Lof/bo7hvZzHQ0JSVhFVgBr3dicDjoqNX
	 ZsWpGrV6kfT+XtOzy+Vsspjydsd4/ayFho2YWYGw8bDpyvWLDcJd2cFKHHT4M3T7lrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=if9TOB+L;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69636606A32F;
	Thu, 17 Dec 2026 15:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69636606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=if9TOB+L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=MIME-Version:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=QIVvcYh4hBDcH49uInLQ31nfDWdIztP6YiKbwbdE2Sc=; b=if9TOB+Ll/+QpO/HNX4fWq+G61
	l3rTctonsWomGhrwDcP9MaJLE04z8+Nw5Xl2N0tE1GRhs1UNmHZ1D+x8gQh/WSomkf6mIChafoQKN
	y/RSaF9qW6aN7PhlKdCOAHTUyohV67NkgN069VzXirkq/Dx05iK/wVY/N1NwDvjTaJROFIPMJf+qy
	JV9YRPHS/T+ozRfdJ2MXJyo4878fWamPQKgbyhUvpQoG02nzLY1BfuOZlT8mvBUMp6l6np90JktAa
	dH7t5m2jm6XrXzXevzmULb37HFC+PqoOHWoHa9YOXlsrX0WG9qY4ynP68w8l0i4mJjUCC+tLlWDA1
	9QR9hxxQ==;
Received: from [2001:8b0:10b:1:cf72:bd0b:6cf4:d144] (helo=u09cd745991455d.ant.amazon.com)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDbm-00000006eLz-20tk;
	Thu, 17 Dec 2026 15:41:30 +0000
Message-ID: <2de5de2105839cb116317ed09bfc843fc579c8c3.camel@infradead.org>
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
From: David Woodhouse <dwmw2@infradead.org>
To: Sean Christopherson <seanjc@google.com>, Rick P Edgecombe
	 <rick.p.edgecombe@intel.com>
Cc: "tglx@kernel.org" <tglx@kernel.org>, "longli@microsoft.com"	
 <longli@microsoft.com>, "luto@kernel.org" <luto@kernel.org>, 
 "alexey.makhalov@broadcom.com"	 <alexey.makhalov@broadcom.com>, Dave Hansen
 <dave.hansen@intel.com>,  "dave.hansen@linux.intel.com"	
 <dave.hansen@linux.intel.com>, "ajay.kaher@broadcom.com"	
 <ajay.kaher@broadcom.com>, "jstultz@google.com" <jstultz@google.com>, Jan
 Kiszka <jan.kiszka@siemens.com>, "haiyangz@microsoft.com"
 <haiyangz@microsoft.com>,  "kas@kernel.org"	 <kas@kernel.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,  "kys@microsoft.com"	
 <kys@microsoft.com>, Dexuan Cui <decui@microsoft.com>,
 "peterz@infradead.org"	 <peterz@infradead.org>, "wei.liu@kernel.org"
 <wei.liu@kernel.org>,  "daniel.lezcano@kernel.org"	
 <daniel.lezcano@kernel.org>, "jgross@suse.com" <jgross@suse.com>, 
 "mlichvar@redhat.com"	 <mlichvar@redhat.com>, "linux-coco@lists.linux.dev"
 <linux-coco@lists.linux.dev>,  Boris Ostrovsky
 <boris.ostrovsky@oracle.com>, "mhklinux@outlook.com"
 <mhklinux@outlook.com>,  "kvm@vger.kernel.org"	 <kvm@vger.kernel.org>,
 "thomas.lendacky@amd.com" <thomas.lendacky@amd.com>, 
 "linux-kernel@vger.kernel.org"	 <linux-kernel@vger.kernel.org>,
 "bcm-kernel-feedback-list@broadcom.com"	
 <bcm-kernel-feedback-list@broadcom.com>, "tglx@linutronix.de"	
 <tglx@linutronix.de>, "nikunj@amd.com" <nikunj@amd.com>, 
 "xen-devel@lists.xenproject.org"	 <xen-devel@lists.xenproject.org>,
 "linux-hyperv@vger.kernel.org"	 <linux-hyperv@vger.kernel.org>,
 "vkuznets@redhat.com" <vkuznets@redhat.com>, 
 "virtualization@lists.linux.dev"	 <virtualization@lists.linux.dev>,
 "sboyd@kernel.org" <sboyd@kernel.org>,  "x86@kernel.org"	 <x86@kernel.org>
Date: Thu, 17 Dec 2026 15:41:22 +0000
In-Reply-To: <ayP4XF2qiXDj3C1d@seanjc-mac.roam.internal>
References: <20260806233609.212337-1-seanjc@google.com>
	 <20260806233609.212337-11-seanjc@google.com>
	 <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com>
	 <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
	 <ayP4XF2qiXDj3C1d@seanjc-mac.roam.internal>
Content-Type: multipart/signed; micalg="sha-256"; protocol="application/pkcs7-signature";
	boundary="=-bqwZ+T8sNWz0aOsvuPkY"
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~24.04 
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html


--=-bqwZ+T8sNWz0aOsvuPkY
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-12-17 at 06:57 -0800, Sean Christopherson wrote:
> On Wed, Dec 16, 2026, Rick P Edgecombe wrote:
> > On Wed, 2026-12-16 at 11:08 -0800, Dave Hansen wrote:
> > > I'll also freely admit I'm resorting to bikeshedding because I don't
> > > deeply understand the claims in the changelog here. I need to spend s=
ome
> > > more quality time with it.
> >=20
> > Limiting to the first 10 patches, it seems the gap being addressed for =
TDX is
> > that when no-kvmclock is *not* set, the host can make the guest's clock=
=C2=A0run at a
> > constant wrong rate. If the guest is relying on kvmclock, then there ar=
e of
> > course lots of ways to mess with the clock. But if the guest has kvmclo=
ck
> > configured, they should usually still be using a different clock. In wh=
ich case,
> > the host could theoretically lengthen timeouts on a constant basis for =
the whole
> > boot, etc for this other clock.
>=20
> Or make time go backwards or jump forwards.=C2=A0 I'm guessing AI can com=
e up with a
> way to exploit that to compromise the guest.
>=20
> > There are a few hardening guides that suggest setting no-kvmclock for T=
DX
> > guests. So, this patch wouldn't change anything under that scenario.=
=20
>=20
> Expecting users to rely on hardening guidelines to workaround a blatant k=
ernel
> flaw is all kinds of ridiculous.

Some might argue that kvmclock itself *is* a kernel flaw.

I actually think we should stop *all* guests using kvmclock when the
TSC is a better choice. Not just confidential guests. And in fact
that's what you *have* done in this series, isn't it?

This part is just ensuring that a TDX guest *knows* that the TSC is a
better choice, and thus doesn't use kvmclock? Seems eminently sensible
to me.

> Disabling kvmclock also forces the guest to fall back to an emulated RTC =
for wall
> time, which is fine since kvmclock's wall time is obviously coming from t=
he same
> source, but it's still gross.

Nah, there are better options for that. The original wallclock time MSR
is also entirely hosed because it expresses a delta between two time
series that don't advance at the same rate (CLOCK_MONOTONIC_RAW drives
the kvmclock, vs. CLOCK_REALTIME which has NTP skew).

And in fact even the PTP hypercall isn't the *best* choice, as that
isn't LM-safe. You really want to be using VMClock to cover live
migration safety.

(Of course, if we're talking TDX here then it's still a toy because
live migration basically doesn't exist without some CPU decrypting and
re-encrypting all the memory content, so your LM has the bandwidth of a
piece of wet string and live migration at scale isn't viable until the
hardware grows up and lets you do direct memory-to-memory transfer of
encrypted content. So the PTP hypercall will suffice.)

> > Sean, can you share anything more about what problems you have seen in =
practice
> > with TDX guests? I'm imagining you would have encountered an issue from=
 the KVM side.
>=20
> I haven't seen problems in practice with TDX, because we don't run a mali=
cious
> hypervisor that mucks with kvmclock.

Some might say that *every* existing mainline Linux KVM hypervisor
mucks with kvmclock. There's a half-merged series as big as this one
which attempts to fix that...

Maybe not malicious, sure. But see Grey's Law :)

> The problems I *have* seen in practice, and others have seen and reported=
[1][2][3],
> are that it's impossible to get Linux-as-a-guest to use TSC for all its c=
locks,
> with the right frequency, when running under KVM.
>=20
> The biggest issue is that even if the TSC is enumerated as constant and n=
onstop,
> the kernel still treats it as potentially unreliable, and so sets up a wa=
tchdog
> on the TSC.=C2=A0 That backfires spectacularly because the watchdog is or=
ders of
> magnitude *less* reliable than the TSC, and so the kernel ends up marking=
 the
> TSC as unreliable and uses a less reliable clocksource.

Linux using the *kvmclock* as the trusted source against which it
declares the TSC to be misbehaving, is for me the height of irony.

--=-bqwZ+T8sNWz0aOsvuPkY
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCE8Ew
ggWvMIIEl6ADAgECAhANkOKMSmGXhF5eMl0rsRhvMA0GCSqGSIb3DQEBDAUAMGUxCzAJBgNVBAYT
AlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xJDAi
BgNVBAMTG0RpZ2lDZXJ0IEFzc3VyZWQgSUQgUm9vdCBHMjAeFw0yNDAzMTMwMDAwMDBaFw0zNDAz
MTIyMzU5NTlaMGIxCzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UE
AxMxRGlnaUNlcnQgQXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTCCAiIw
DQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAOfSIeC0vv1xPQ+dgSxbIIrkaru6skAWJYaGFzmv
q4Kq+2wU2jxhcWlJg/JeP5jEkq/LM3pn5aaLao79j+XRmS7J1ZpJKUODJVoM4s9MQJhTMvo4qS5Z
S64g6QR7Obkz3I1Lr3aWeSBmDDEyzue+NKtuWZ1Cxy3RdXo/w5HgRc3l2AercOM3Gt1XonTzEtTb
Z/Hwc0Sn9Gz8RmGRK6Ka4hVDl8q/2l110KaV233Kh5etP0csXS8MIMdVRfRu3sc5hp13DG7lCKzK
72a2GEpI8Wpl26G6I1/LMzz/98T+FqjTqxsdquk7Cj7m2vKGLW1BorpQH7WFGPdJQXJe1hfbfiZA
CcVdCtl4nAacFacmsiArZBfX7AQGL7isvHUwwYFEtcApyGW4p2Lt+t8nvU0CANA6BHOpOz1xOP8W
mAESbUriIjyuTUf3fJ9oDNCurVqhASMJCDaWI3lYX/QAoiAzt6akqbbZxo2ujW7mGGqc0KxqE2cs
h2T79v7pC8aUtHBfwNrTR19GnZVxE0eQ7ViIQhR6mpSaUQFA9sG+cmD2G8TnCgYsLa0q8De6F61a
CBevQGHNzrbZ3JAMneveYg/Jy1XxQHDRcvrMfWKe0jjcWbdKYlaGVPm5V1ILwYz7Yv5ewo3NUrxI
GJiywe9qPhuJSDZs7VehTuI0FxGIsgKzVjgbAgMBAAGjggFcMIIBWDASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBT3m6JO05fF9DQPQw6Bhc6RkzKv+TAfBgNVHSMEGDAWgBTOw0q5mVXyuNtg
v6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwHQYDVR0lBBYwFAYIKwYBBQUHAwQGCCsGAQUFBwMC
MHkGCCsGAQUFBwEBBG0wazAkBggrBgEFBQcwAYYYaHR0cDovL29jc3AuZGlnaWNlcnQuY29tMEMG
CCsGAQUFBzAChjdodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURS
b290RzIuY3J0MEUGA1UdHwQ+MDwwOqA4oDaGNGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdp
Q2VydEFzc3VyZWRJRFJvb3RHMi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUA
A4IBAQA+b8Uw53sDspdZgukU+qzLyyHkcjlxGGhHlP+zrmDLKm1wEFvCRS2pili3Hy67i8N4N5NU
vw5Rg6kv3lxb9S9Rktxk43k+tvm68pl7OxQE55ZjVY87P0lUPGwEqOOwLLyH02ZQcsfq5p5LrOH9
0JvmvZ1yy73HS+VpDAqOlytE0NSvTIRqFFkKQGQwfjvtql9YflujuNNvJztjBaHKYZsnNSg+J38o
jYq4TP3pSg3UdVH0PncVjPQyqxC9xef5Xae92Kbkzol3x7Nel3A1bwAkalrDMspvTHvey6LfiBks
FIqviTnoy7fgjaRAJgHS+RXx/cmuRd3rUAclSVVrYu8RMIIHAzCCBOugAwIBAgIQAzUotrsybJHx
HTjKOIVdIDANBgkqhkiG9w0BAQsFADBiMQswCQYDVQQGEwJVUzEXMBUGA1UEChMORGlnaUNlcnQs
IEluYy4xOjA4BgNVBAMTMURpZ2lDZXJ0IEFzc3VyZWQgRzIgU01JTUUgUlNBNDA5NiBTSEEzODQg
MjAyNCBDQTEwHhcNMjYwNzE4MDAwMDAwWhcNMjgwMTA0MjM1OTU5WjAeMRwwGgYDVQQDDBNkd213
MkBpbmZyYWRlYWQub3JnMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEA2pYux73kdbYX
sWF8f1u6DJP91qcqaZetsyfPkZk0B+MmXmAEv0kVes5n15V2mbDThOnpoPFly0UugQO9JYqLfrtD
tKD5yL58fgrDB9Dw+LQikgrHafl6YSCds5AvUu/8hw2J6noKrcOLJpKlKn9Fl/4IB9Q3JIdLx5aa
EtTqMalIPqHFOlgrJ7s+aua8xbB8YQ9ahqYBXWRJNv3P/2b1DYtdrz1oqZPE3CcB8Pc6Gf2a1Tcm
6TAgtEx7Cf1BFcrsrMz7TWHmGQITieNb2r9UYWSc2Gp+GtYFNJCgT0JJXKUBIauPMKBLteYrL8Fo
ff/uY44dC/mDWjdCP/5x0qelPQjlBvWdHL5zvBTOj06rJ0m3HNI/hnIcDh0Qu2j9reb9rLVcdym6
bWmBM4uDEB8Zv9Ph0KTBFSy1IosyakuD1j1Os30EzjGfbi0EUXIvnOcYbTBAbM5UAzrxEHMhBvoX
Pvnx+OyvjJmc9tWxTX6AcSz+m40esbT17URBeZS18afgieiikm5TynlUYP1LciR3hSgGVzvGXnKO
02VDFR5itGWdRKZ2W5wIShNfWfhSa0D0K5UdIDt5Qc7sjzwK1Yb1sY5Tu0uA5mhIS82q1ov83uxB
sFkriNnhGv/M1NCDVLBiOMsHu73qUM+yKmgKLwF9Hfn9WI25glbAMI4S5r3hYzcCAwEAAaOCAfcw
ggHzMB8GA1UdIwQYMBaAFPebok7Tl8X0NA9DDoGFzpGTMq/5MB0GA1UdDgQWBBRcYhqbcGzn1jrT
JOZaB8O7qllDpzAwBgNVHREEKTAngRNkd213MkBpbmZyYWRlYWQub3JngRBkYXZpZEB3b29kaG91
LnNlMBQGA1UdIAQNMAswCQYHZ4EMAQUBAjAOBgNVHQ8BAf8EBAMCBeAwHQYDVR0lBBYwFAYIKwYB
BQUHAwIGCCsGAQUFBwMEMIGpBgNVHR8EgaEwgZ4wTaBLoEmGR2h0dHA6Ly9jcmwzLmRpZ2ljZXJ0
LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsME2gS6BJ
hkdodHRwOi8vY3JsNC5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZT
SEEzODQyMDI0Q0ExLmNybDCBjQYIKwYBBQUHAQEEgYAwfjAkBggrBgEFBQcwAYYYaHR0cDovL29j
c3AuZGlnaWNlcnQuY29tMFYGCCsGAQUFBzAChkpodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20v
RGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZTSEEzODQyMDI0Q0ExLmNydDANBgkqhkiG9w0B
AQsFAAOCAgEAocabrh1cPd5s3vY5rnlBVQSTc7zs2ZWs67dAIltR+05WELrYClVzzUhMs/LOJPlr
EUo45UDDomXq38DxFepaPd9+iNLjXfn33EX/IG44j04lU/oF/Rg9VeQILkYLbCZ/x9wOjNHZc4SN
ydY7Dhvf/sT5aBz88u7D5+azZJ7Qf1U57wYseCH1Mt0nDrtr5y19IJ8D9xJJ33RFL6vfpHZBBAQ8
+3RqkKNxLoV2aFvQhxdhjNLDqTv3LjUIdicwPraN7JkxEu7CV2Lka7eRqJgkWL7SK0YmBjGpRafs
+icP/ON5RCCKTTb6VlX8eTG2sJJfsFhvJNCCt6xexbWzWtIrfP7NvPBvwBB737AyEGBZkS5aNizT
McURJGTv9UKvBh1LF/+tNhYtLvPCN7oecGzhCHht9jcwSkygTo3Y6YlK3QgOu+ncmiBbfeuwlLZ1
LxbYvG6hgNqXv7u6YyADbYajAQJXJ2OQen39pm3Q/AQSyLYG+B8lDglWsM8tYXPlEdrYJcksGK6F
nqIX6Bumn43rBooLJdiZp4WmfWdL2pxe+LxRDjprmqu1WprixDxULSTOKJZoqTlugs6y3Bc+if+s
gHnBBtz9WQ6MtPHkh7zONDAFIKcBmv8OqPQCx0F3Wv3OEybwMpXx0OsKgK8wLldaX1pXcMuyDgTL
Sqs0AV0OHUgwggcDMIIE66ADAgECAhADNSi2uzJskfEdOMo4hV0gMA0GCSqGSIb3DQEBCwUAMGIx
CzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UEAxMxRGlnaUNlcnQg
QXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTAeFw0yNjA3MTgwMDAwMDBa
Fw0yODAxMDQyMzU5NTlaMB4xHDAaBgNVBAMME2R3bXcyQGluZnJhZGVhZC5vcmcwggIiMA0GCSqG
SIb3DQEBAQUAA4ICDwAwggIKAoICAQDali7HveR1thexYXx/W7oMk/3Wpyppl62zJ8+RmTQH4yZe
YAS/SRV6zmfXlXaZsNOE6emg8WXLRS6BA70liot+u0O0oPnIvnx+CsMH0PD4tCKSCsdp+XphIJ2z
kC9S7/yHDYnqegqtw4smkqUqf0WX/ggH1Dckh0vHlpoS1OoxqUg+ocU6WCsnuz5q5rzFsHxhD1qG
pgFdZEk2/c//ZvUNi12vPWipk8TcJwHw9zoZ/ZrVNybpMCC0THsJ/UEVyuyszPtNYeYZAhOJ41va
v1RhZJzYan4a1gU0kKBPQklcpQEhq48woEu15isvwWh9/+5jjh0L+YNaN0I//nHSp6U9COUG9Z0c
vnO8FM6PTqsnSbcc0j+GchwOHRC7aP2t5v2stVx3KbptaYEzi4MQHxm/0+HQpMEVLLUiizJqS4PW
PU6zfQTOMZ9uLQRRci+c5xhtMEBszlQDOvEQcyEG+hc++fH47K+MmZz21bFNfoBxLP6bjR6xtPXt
REF5lLXxp+CJ6KKSblPKeVRg/UtyJHeFKAZXO8Zeco7TZUMVHmK0ZZ1EpnZbnAhKE19Z+FJrQPQr
lR0gO3lBzuyPPArVhvWxjlO7S4DmaEhLzarWi/ze7EGwWSuI2eEa/8zU0INUsGI4ywe7vepQz7Iq
aAovAX0d+f1YjbmCVsAwjhLmveFjNwIDAQABo4IB9zCCAfMwHwYDVR0jBBgwFoAU95uiTtOXxfQ0
D0MOgYXOkZMyr/kwHQYDVR0OBBYEFFxiGptwbOfWOtMk5loHw7uqWUOnMDAGA1UdEQQpMCeBE2R3
bXcyQGluZnJhZGVhZC5vcmeBEGRhdmlkQHdvb2Rob3Uuc2UwFAYDVR0gBA0wCzAJBgdngQwBBQEC
MA4GA1UdDwEB/wQEAwIF4DAdBgNVHSUEFjAUBggrBgEFBQcDAgYIKwYBBQUHAwQwgakGA1UdHwSB
oTCBnjBNoEugSYZHaHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZEcyU01J
TUVSU0E0MDk2U0hBMzg0MjAyNENBMS5jcmwwTaBLoEmGR2h0dHA6Ly9jcmw0LmRpZ2ljZXJ0LmNv
bS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsMIGNBggrBgEF
BQcBAQSBgDB+MCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wVgYIKwYBBQUH
MAKGSmh0dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNB
NDA5NlNIQTM4NDIwMjRDQTEuY3J0MA0GCSqGSIb3DQEBCwUAA4ICAQChxpuuHVw93mze9jmueUFV
BJNzvOzZlazrt0AiW1H7TlYQutgKVXPNSEyz8s4k+WsRSjjlQMOiZerfwPEV6lo9336I0uNd+ffc
Rf8gbjiPTiVT+gX9GD1V5AguRgtsJn/H3A6M0dlzhI3J1jsOG9/+xPloHPzy7sPn5rNkntB/VTnv
Bix4IfUy3ScOu2vnLX0gnwP3EknfdEUvq9+kdkEEBDz7dGqQo3EuhXZoW9CHF2GM0sOpO/cuNQh2
JzA+to3smTES7sJXYuRrt5GomCRYvtIrRiYGMalFp+z6Jw/843lEIIpNNvpWVfx5Mbawkl+wWG8k
0IK3rF7FtbNa0it8/s288G/AEHvfsDIQYFmRLlo2LNMxxREkZO/1Qq8GHUsX/602Fi0u88I3uh5w
bOEIeG32NzBKTKBOjdjpiUrdCA676dyaIFt967CUtnUvFti8bqGA2pe/u7pjIANthqMBAlcnY5B6
ff2mbdD8BBLItgb4HyUOCVawzy1hc+UR2tglySwYroWeohfoG6afjesGigsl2JmnhaZ9Z0vanF74
vFEOOmuaq7VamuLEPFQtJM4olmipOW6CzrLcFz6J/6yAecEG3P1ZDoy08eSHvM40MAUgpwGa/w6o
9ALHQXda/c4TJvAylfHQ6wqArzAuV1pfWldwy7IOBMtKqzQBXQ4dSDGCBCAwggQcAgEBMHYwYjEL
MAkGA1UEBhMCVVMxFzAVBgNVBAoTDkRpZ2lDZXJ0LCBJbmMuMTowOAYDVQQDEzFEaWdpQ2VydCBB
c3N1cmVkIEcyIFNNSU1FIFJTQTQwOTYgU0hBMzg0IDIwMjQgQ0ExAhADNSi2uzJskfEdOMo4hV0g
MA0GCWCGSAFlAwQCAQUAoIIBezAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJ
BTEPFw0yNjEyMTcxNTQxMjJaMC8GCSqGSIb3DQEJBDEiBCCULZgoR21NZMa4FVU0Jglarx05A90r
+XyFXtJ+Y8SWSDCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJVUzEXMBUGA1UEChMORGln
aUNlcnQsIEluYy4xOjA4BgNVBAMTMURpZ2lDZXJ0IEFzc3VyZWQgRzIgU01JTUUgUlNBNDA5NiBT
SEEzODQgMjAyNCBDQTECEAM1KLa7MmyR8R04yjiFXSAwgYcGCyqGSIb3DQEJEAILMXigdjBiMQsw
CQYDVQQGEwJVUzEXMBUGA1UEChMORGlnaUNlcnQsIEluYy4xOjA4BgNVBAMTMURpZ2lDZXJ0IEFz
c3VyZWQgRzIgU01JTUUgUlNBNDA5NiBTSEEzODQgMjAyNCBDQTECEAM1KLa7MmyR8R04yjiFXSAw
DQYJKoZIhvcNAQEBBQAEggIAi3o17KPwkQ/ZpngC4cZAT28LKEZlOUX5tobutTorcIqkg9r2SEvS
gLFHoKQqinBRT1wBfgO899u0wCD7mPCWPI0uDZwJNakw8+11CMH0OH4bNJmkY6+/k1daVCGeLqdE
ZhkqeaxPI6kxAJVzTqbMjVTkNx6mCkMh1UhICCjdz/At3ChXQ5httozQhZFNBLNlSFlAtSMr+50y
HCNcuw82GxXDp39Mz8KLFKW1KrgBKoH90je+jr9ikZspfHTcSslSOcijr4MekTVWdh0uSRTAWgVI
+BwDsJMIHpRzEHUG29+2HNBqJgQbNK7slZDGqm2ilDU788oeGZFo2ImeYUpQYqcwZ5fAIXnt/geW
q0z/fQNfziFau60r+pOz1ekYJ0vjcMaejl9TF5SVRFwCcx2bWRQBWYShYx4dAusBZ5GnHr5MEkT4
6wA7yl5GrbxYhIEyJUNyC+HqboqVwrwk7F3O+RiYi1TnMeeLycTHgkwLMHMkt/Ph68PsPB+GKP8o
qWoafhUyUeHF37D+nA7TPD+TQ+uSTRFcWFy9+gKGWCbltOZrYqlSYl3UlYIKbisBk41NsNyHHS1H
xgqRV4ShsA9schxKejLNn3B3zyiHwx4nNZAg4zFYvhXHD2/upnF01KVjuW24DK7B2XCs+aU2LjfN
gx+vhtRly7eAQ4cWyEIMh4gAAAAAAAA=


--=-bqwZ+T8sNWz0aOsvuPkY--
